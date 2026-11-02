import 'package:image_picker/image_picker.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:harafi/core/network/supabase_client.dart';
import 'package:harafi/features/auth/presentation/providers/auth_provider.dart';
import 'package:harafi/features/auth/presentation/providers/auth_state.dart';

part 'craftsman_profile_editor_provider.g.dart';

enum CraftsmanProfileEditorMessage {
  none,
  invalidName,
  invalidWhatsapp,
  cityRequired,
  craftRequired,
  yearsInvalid,
  priceInvalid,
  bioTooLong,
  avatarUpdated,
  profileSaved,
  unknownError,
}

class CraftsmanProfileEditorState {
  final String userId;
  final String craftsmanProfileId;
  final String fullName;
  final String phone;
  final String whatsapp;
  final String city;
  final String? avatarUrl;
  final String bio;
  final int? craftId;
  final int yearsExp;
  final double priceStarts;
  final bool isAvailable;
  final bool isUploadingAvatar;
  final bool isSaving;
  final bool saveSuccess;
  final CraftsmanProfileEditorMessage message;

  const CraftsmanProfileEditorState({
    required this.userId,
    required this.craftsmanProfileId,
    required this.fullName,
    required this.phone,
    required this.whatsapp,
    required this.city,
    required this.avatarUrl,
    required this.bio,
    required this.craftId,
    required this.yearsExp,
    required this.priceStarts,
    required this.isAvailable,
    required this.isUploadingAvatar,
    required this.isSaving,
    required this.saveSuccess,
    required this.message,
  });

  CraftsmanProfileEditorState copyWith({
    String? userId,
    String? craftsmanProfileId,
    String? fullName,
    String? phone,
    String? whatsapp,
    String? city,
    String? avatarUrl,
    String? bio,
    int? craftId,
    int? yearsExp,
    double? priceStarts,
    bool? isAvailable,
    bool? isUploadingAvatar,
    bool? isSaving,
    bool? saveSuccess,
    CraftsmanProfileEditorMessage? message,
  }) {
    return CraftsmanProfileEditorState(
      userId: userId ?? this.userId,
      craftsmanProfileId: craftsmanProfileId ?? this.craftsmanProfileId,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      whatsapp: whatsapp ?? this.whatsapp,
      city: city ?? this.city,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      craftId: craftId ?? this.craftId,
      yearsExp: yearsExp ?? this.yearsExp,
      priceStarts: priceStarts ?? this.priceStarts,
      isAvailable: isAvailable ?? this.isAvailable,
      isUploadingAvatar: isUploadingAvatar ?? this.isUploadingAvatar,
      isSaving: isSaving ?? this.isSaving,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      message: message ?? this.message,
    );
  }
}

@riverpod
class CraftsmanProfileEditor extends _$CraftsmanProfileEditor {
  @override
  FutureOr<CraftsmanProfileEditorState> build() async {
    final authState = ref.watch(authProvider);
    final user = authState.maybeWhen(
      authenticated: (u, _) => u,
      orElse: () => null,
    );

    if (user == null) {
      throw Exception('unauthenticated');
    }

    final supabase = ref.watch(supabaseClientProvider);

    final response = await supabase
        .from('craftsman_profiles')
        .select('''
          id, user_id, craft_id, bio, price_starts,
          years_exp, is_available,
          profiles(id, full_name, phone, whatsapp, city, avatar_url)
        ''')
        .eq('user_id', user.id)
        .single();

    final profileData = _castMap(response['profiles']);

    return CraftsmanProfileEditorState(
      userId: user.id,
      craftsmanProfileId: response['id']?.toString() ?? '',
      fullName: profileData['full_name']?.toString() ?? user.fullName ?? '',
      phone: profileData['phone']?.toString() ?? user.phone,
      whatsapp: profileData['whatsapp']?.toString() ?? '',
      city: profileData['city']?.toString() ?? '',
      avatarUrl: profileData['avatar_url']?.toString(),
      bio: response['bio']?.toString() ?? '',
      craftId: _toIntOrNull(response['craft_id']),
      yearsExp: _toInt(response['years_exp']),
      priceStarts: _toDouble(response['price_starts']),
      isAvailable: _toBool(response['is_available']),
      isUploadingAvatar: false,
      isSaving: false,
      saveSuccess: false,
      message: CraftsmanProfileEditorMessage.none,
    );
  }

  Future<void> pickAndUploadAvatar(ImageSource source) async {
    final current = state.asData?.value;
    if (current == null || current.isUploadingAvatar) return;

    state = AsyncData(
      current.copyWith(
        isUploadingAvatar: true,
        saveSuccess: false,
        message: CraftsmanProfileEditorMessage.none,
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
          message: CraftsmanProfileEditorMessage.avatarUpdated,
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(
          isUploadingAvatar: false,
          message: CraftsmanProfileEditorMessage.unknownError,
        ),
      );
    }
  }

  Future<void> saveProfile({
    required String fullName,
    required String whatsapp,
    required String city,
    required String bio,
    required int? craftId,
    required int yearsExp,
    required double priceStarts,
    required bool isAvailable,
  }) async {
    final current = state.asData?.value;
    if (current == null || current.isSaving) return;

    final normalizedName = fullName.trim();
    final normalizedWhatsapp = whatsapp.trim();
    final normalizedCity = city.trim();
    final normalizedBio = bio.trim();

    if (normalizedName.length < 3) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.invalidName,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (normalizedCity.isEmpty) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.cityRequired,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (normalizedWhatsapp.isNotEmpty &&
        !_isValidWhatsapp(normalizedWhatsapp)) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.invalidWhatsapp,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (craftId == null) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.craftRequired,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (yearsExp <= 0) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.yearsInvalid,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (priceStarts <= 0) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.priceInvalid,
          saveSuccess: false,
        ),
      );
      return;
    }

    if (normalizedBio.length > 200) {
      state = AsyncData(
        current.copyWith(
          message: CraftsmanProfileEditorMessage.bioTooLong,
          saveSuccess: false,
        ),
      );
      return;
    }

    state = AsyncData(
      current.copyWith(
        isSaving: true,
        saveSuccess: false,
        message: CraftsmanProfileEditorMessage.none,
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

      await supabase
          .from('craftsman_profiles')
          .update({
            'bio': normalizedBio.isEmpty ? null : normalizedBio,
            'craft_id': craftId,
            'years_exp': yearsExp,
            'price_starts': priceStarts,
            'is_available': isAvailable,
          })
          .eq('user_id', current.userId);

      state = AsyncData(
        current.copyWith(
          fullName: normalizedName,
          whatsapp: normalizedWhatsapp,
          city: normalizedCity,
          bio: normalizedBio,
          craftId: craftId,
          yearsExp: yearsExp,
          priceStarts: priceStarts,
          isAvailable: isAvailable,
          isSaving: false,
          saveSuccess: true,
          message: CraftsmanProfileEditorMessage.profileSaved,
        ),
      );
    } catch (_) {
      state = AsyncData(
        current.copyWith(
          isSaving: false,
          saveSuccess: false,
          message: CraftsmanProfileEditorMessage.unknownError,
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
        message: CraftsmanProfileEditorMessage.none,
      ),
    );
  }

  bool _isValidWhatsapp(String value) {
    final regex = RegExp(r'^(09\d{8}|\+9639\d{8})$');
    return regex.hasMatch(value);
  }

  bool _toBool(dynamic raw) {
    if (raw is bool) return raw;
    if (raw is num) return raw != 0;
    if (raw is String) {
      final value = raw.toLowerCase().trim();
      return value == 'true' || value == '1';
    }
    return true;
  }

  double _toDouble(dynamic raw) {
    if (raw is num) return raw.toDouble();
    if (raw is String) return double.tryParse(raw) ?? 0;
    return 0;
  }

  int _toInt(dynamic raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw) ?? 0;
    return 0;
  }

  int? _toIntOrNull(dynamic raw) {
    if (raw == null) return null;
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) return int.tryParse(raw);
    return null;
  }

  Map<String, dynamic> _castMap(dynamic raw) {
    if (raw is! Map) return const <String, dynamic>{};
    return raw.map((key, value) => MapEntry('$key', value));
  }
}
