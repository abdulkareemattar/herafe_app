import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';

part 'customer_profile_editor_provider.g.dart';

enum CustomerProfileEditorMessage {
  none,
  invalidName,
  invalidWhatsapp,
  cityRequired,
  avatarUpdated,
  profileSaved,
  deleteKeywordMismatch,
  accountDeleted,
  unknownError,
}

class CustomerProfileEditorState {
  final String userId;
  final String fullName;
  final String phone;
  final String whatsapp;
  final String city;
  final String? avatarUrl;
  final bool isUploadingAvatar;
  final bool isSaving;
  final bool isDeleting;
  final bool saveSuccess;
  final bool deleteSuccess;
  final CustomerProfileEditorMessage message;

  const CustomerProfileEditorState({
    required this.userId,
    required this.fullName,
    required this.phone,
    required this.whatsapp,
    required this.city,
    required this.avatarUrl,
    required this.isUploadingAvatar,
    required this.isSaving,
    required this.isDeleting,
    required this.saveSuccess,
    required this.deleteSuccess,
    required this.message,
  });

  CustomerProfileEditorState copyWith({
    String? userId,
    String? fullName,
    String? phone,
    String? whatsapp,
    String? city,
    String? avatarUrl,
    bool? isUploadingAvatar,
    bool? isSaving,
    bool? isDeleting,
    bool? saveSuccess,
    bool? deleteSuccess,
    CustomerProfileEditorMessage? message,
  }) {
    return CustomerProfileEditorState(
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      city: city ?? this.city,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      isSaving: isSaving ?? this.isSaving,
      isDeleting: isDeleting ?? this.isDeleting,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      deleteSuccess: deleteSuccess ?? this.deleteSuccess,
      message: message ?? this.message,
    );
  }
}

@riverpod
class CustomerProfileEditor extends _$CustomerProfileEditor {
  @override
  FutureOr<CustomerProfileEditorState> build() async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, _) => u,
      orElse: () => null,
    );

    if (user == null) {
      throw Exception('unauthenticated');
    }

    final supabase = ref.watch(supabaseClientProvider);

    final profileResponse = await supabase
        .from('profiles')
        .select('''
          id, full_name, phone, whatsapp,
          city, avatar_url
        ''')
        .eq('id', user.id)
        .single();

    return CustomerProfileEditorState(
      userId: user.id,
      fullName: profileResponse['full_name']?.toString() ?? user.fullName ?? '',
      phone: profileResponse['phone']?.toString() ?? user.phone,
      whatsapp: profileResponse['whatsapp']?.toString() ?? '',
      city: profileResponse['city']?.toString() ?? '',
      avatarUrl: profileResponse['avatar_url']?.toString(),
      isUploadingAvatar: false,
      isSaving: false,
      isDeleting: false,
      saveSuccess: false,
      deleteSuccess: false,
      message: CustomerProfileEditorMessage.none,
    );
  }

  Future<void> pickAndUploadAvatar(ImageSource source) async {
    final current = state.asData?.value;
    if (current == null || current.isUploadingAvatar) return;

    state = AsyncData(
      current.copyWith(
        isUploadingAvatar: true,
        message: CustomerProfileEditorMessage.none,
        saveSuccess: false,
      ),
    );

    try {
      final picker = ImagePicker();
      final file = await picker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 88,
      );

      if (file == null) {
        state = AsyncData(current.copyWith(isUploadingAvatar: false));
        return;
      }

      final supabase = ref.read(supabaseClientProvider);
      final bytes = await file.readAsBytes();
      final storagePath =
          '${current.userId}/avatar_${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabase.storage
          .from('avatars')
          .uploadBinary(
            storagePath,
            bytes,
            fileOptions: const FileOptions(
              cacheControl: '3600',
              contentType: 'image/jpeg',
            ),
          );

      final publicUrl = supabase.storage
          .from('avatars')
          .getPublicUrl(storagePath);

      await supabase
          .from('profiles')
          .update({'avatar_url': publicUrl})
          .eq('id', current.userId);

      state = AsyncData(
        current.copyWith(
          avatarUrl: publicUrl,
          isUploadingAvatar: false,
          message: CustomerProfileEditorMessage.avatarUpdated,
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(
          isUploadingAvatar: false,
          message: CustomerProfileEditorMessage.unknownError,
        ),
      );
    }
  }

  Future<void> saveProfile({
    required String fullName,
    required String whatsapp,
    required String city,
  }) async {
    final current = state.asData?.value;
    if (current == null || current.isSaving) return;

    final normalizedName = fullName.trim();
    final normalizedWhatsapp = whatsapp.trim();
    final normalizedCity = city.trim();

    if (normalizedName.length < 3) {
      state = AsyncData(
        current.copyWith(
          message: CustomerProfileEditorMessage.invalidName,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (normalizedCity.isEmpty) {
      state = AsyncData(
        current.copyWith(
          message: CustomerProfileEditorMessage.cityRequired,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (normalizedWhatsapp.isNotEmpty &&
        !_isValidWhatsapp(normalizedWhatsapp)) {
      state = AsyncData(
        current.copyWith(
          message: CustomerProfileEditorMessage.invalidWhatsapp,
          saveSuccess: false,
        ),
      );
      return;
    }

    state = AsyncData(
      current.copyWith(
        isSaving: true,
        saveSuccess: false,
        message: CustomerProfileEditorMessage.none,
      ),
    );

    try {
      final supabase = ref.read(supabaseClientProvider);

      await supabase
          .from('profiles')
          .update({
            'full_name': normalizedName,
            'whatsapp': normalizedWhatsapp.isEmpty ? null : normalizedWhatsapp,
            'city': normalizedCity,
            'avatar_url': current.avatarUrl,
          })
          .eq('id', current.userId);

      await ref.read(authProvider.notifier).checkAuthStatus();

      state = AsyncData(
        current.copyWith(
          fullName: normalizedName,
          whatsapp: normalizedWhatsapp,
          city: normalizedCity,
          isSaving: false,
          saveSuccess: true,
          message: CustomerProfileEditorMessage.profileSaved,
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(
          isSaving: false,
          saveSuccess: false,
          message: CustomerProfileEditorMessage.unknownError,
        ),
      );
    }
  }

  Future<void> deactivateAccount({required bool validDeleteKeyword}) async {
    final current = state.asData?.value;
    if (current == null || current.isDeleting) return;

    if (!validDeleteKeyword) {
      state = AsyncData(
        current.copyWith(
          message: CustomerProfileEditorMessage.deleteKeywordMismatch,
          deleteSuccess: false,
        ),
      );
      return;
    }

    state = AsyncData(
      current.copyWith(
        isDeleting: true,
        deleteSuccess: false,
        message: CustomerProfileEditorMessage.none,
      ),
    );

    try {
      final supabase = ref.read(supabaseClientProvider);

      await supabase
          .from('profiles')
          .update({'is_active': false})
          .eq('id', current.userId);

      await supabase.auth.signOut();

      state = AsyncData(
        current.copyWith(
          isDeleting: false,
          deleteSuccess: true,
          message: CustomerProfileEditorMessage.accountDeleted,
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(
          isDeleting: false,
          deleteSuccess: false,
          message: CustomerProfileEditorMessage.unknownError,
        ),
      );
    }
  }

  void clearSignals() {
    final current = state.asData?.value;
    if (current == null) return;

    state = AsyncData(
      current.copyWith(
        saveSuccess: false,
        deleteSuccess: false,
        message: CustomerProfileEditorMessage.none,
      ),
    );
  }

  bool _isValidWhatsapp(String value) {
    final regex = RegExp(r'^(09\d{8}|\+9639\d{8})$');
    return regex.hasMatch(value);
  }
}
