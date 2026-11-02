import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/utils/extensions.dart';
import 'package:harafi/features/portfolio/domain/entities/portfolio_item_entity.dart';
import 'package:harafi/features/portfolio/presentation/providers/portfolio_provider.dart';
import 'package:harafi/features/profile/presentation/providers/craftsman_profile_dashboard_provider.dart';
import 'package:harafi/shared/widgets/app_snackbar.dart';
import 'package:harafi/shared/widgets/shared_app_bar.dart';

class ManagePortfolioScreen extends ConsumerStatefulWidget {
  final String craftsmanId;

  const ManagePortfolioScreen({
    super.key,
    required this.craftsmanId,
  });

  @override
  ConsumerState<ManagePortfolioScreen> createState() =>
      _ManagePortfolioScreenState();
}

class _ManagePortfolioScreenState extends ConsumerState<ManagePortfolioScreen> {
  bool _isSubmitting = false;
  bool _isLoading = true;
  String? _loadError;
  bool _didMutate = false;
  List<PortfolioItemEntity> _items = const <PortfolioItemEntity>[];

  @override
  void initState() {
    super.initState();
    if (kDebugMode) {
      debugPrint('[PORTFOLIO_MGR] init craftsmanId=${widget.craftsmanId}');
    }
    _loadPortfolioItems();
  }

  @override
  void dispose() {
    if (_didMutate) {
      ref.invalidate(craftsmanProfileDashboardProvider);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: SharedAppBar(
        title: context.loc.profileMenuManagePortfolio,
        showNotifications: false,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isSubmitting ? null : _handleAddPortfolioItem,
        icon: Icon(Icons.add_photo_alternate_outlined, size: 20.r),
        label: Text(
          context.loc.addImage,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w700,
            fontFamily: 'Cairo',
          ),
        ),
      ),
      body: Stack(
        children: [
          _buildBody(),
          if (_isSubmitting)
            Positioned.fill(
              child: ColoredBox(
                color: Colors.black.withValues(alpha: 0.35),
                child: const Center(child: CircularProgressIndicator()),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_loadError != null) {
      return _ManagePortfolioErrorState(onRetry: _loadPortfolioItems);
    }

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.border),
            ),
            child: Text(
              context.loc.profilePortfolioManageHint,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
              ),
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Expanded(
          child: _items.isEmpty
              ? _ManagePortfolioEmptyState(message: context.loc.noPortfolioYet)
              : GridView.builder(
                  padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 96.h),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    return _PortfolioGridCard(
                      item: item,
                      onTap: () => _openFullGallery(
                        items: _items,
                        initialIndex: index,
                      ),
                      onDelete: _isSubmitting
                          ? null
                          : () => _handleDeletePortfolioItem(item),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _loadPortfolioItems() async {
    final sw = Stopwatch()..start();
    if (!mounted) return;

    setState(() {
      _isLoading = true;
      _loadError = null;
    });

    final result = await ref.read(portfolioRepositoryProvider).getPortfolioItems(
          craftsmanId: widget.craftsmanId,
        );

    if (!mounted) return;

    result.fold(
      (failure) {
        if (kDebugMode) {
          debugPrint(
            '[PORTFOLIO_MGR] load error after ${sw.elapsedMilliseconds}ms: ${failure.message}',
          );
        }
        setState(() {
          _isLoading = false;
          _loadError = failure.message;
        });
      },
      (items) {
        if (kDebugMode) {
          debugPrint(
            '[PORTFOLIO_MGR] load success count=${items.length} in ${sw.elapsedMilliseconds}ms',
          );
        }
        setState(() {
          _isLoading = false;
          _loadError = null;
          _items = items;
        });
      },
    );
  }

  Future<void> _handleAddPortfolioItem() async {
    if (kDebugMode) {
      debugPrint('[PORTFOLIO_MGR] add tapped');
    }
    final source = await _showImageSourcePicker();
    if (source == null) return;

    final picker = ImagePicker();
    final sw = Stopwatch()..start();
    final pickedFile = await picker.pickImage(
      source: source,
      maxWidth: 1600,
      maxHeight: 1600,
      imageQuality: 88,
    );

    if (pickedFile == null) return;

    if (kDebugMode) {
      debugPrint(
        '[PORTFOLIO_MGR] image picked after ${sw.elapsedMilliseconds}ms path=${pickedFile.path}',
      );
    }

    final imageTitle = await _showTitleDialog();
    if (imageTitle == null) return;

    await _setSubmitting(true);

    try {
      final result = await ref.read(portfolioRepositoryProvider).addPortfolioItem(
            craftsmanId: widget.craftsmanId,
            imageFile: File(pickedFile.path),
        description: imageTitle.trim().isEmpty ? null : imageTitle.trim(),
          );

      if (!mounted) return;

      await result.fold(
        (failure) async {
          if (kDebugMode) {
            debugPrint(
              '[PORTFOLIO_MGR] add failed after ${sw.elapsedMilliseconds}ms: ${failure.message}',
            );
          }
          final message = failure.message.trim().isEmpty
              ? context.loc.errorLoadingData
              : failure.message;
          AppSnackBar.show(
            context: context,
            message: message,
            variant: AppSnackBarVariant.error,
          );
        },
        (addedItem) async {
          if (kDebugMode) {
            debugPrint(
              '[PORTFOLIO_MGR] add success id=${addedItem.id} in ${sw.elapsedMilliseconds}ms',
            );
          }
          if (!mounted) return;
          setState(() {
            _items = [
              addedItem,
              ..._items,
            ];
            _didMutate = true;
          });
          if (!mounted) return;
          AppSnackBar.show(
            context: context,
            message: context.loc.profilePortfolioAdded,
            variant: AppSnackBarVariant.success,
          );
        },
      );
    } catch (_) {
      if (!mounted) return;
      AppSnackBar.show(
        context: context,
        message: context.loc.errorLoadingData,
        variant: AppSnackBarVariant.error,
      );
    } finally {
      await _setSubmitting(false);
    }
  }

  Future<void> _handleDeletePortfolioItem(PortfolioItemEntity item) async {
    if (kDebugMode) {
      debugPrint('[PORTFOLIO_MGR] delete tapped id=${item.id}');
    }
    final shouldDelete = await _showDeleteConfirmDialog();
    if (shouldDelete != true) return;

    await _setSubmitting(true);

    try {
      final result = await ref
          .read(portfolioRepositoryProvider)
          .deletePortfolioItem(
            craftsmanId: widget.craftsmanId,
            portfolioItemId: item.id,
          );

      if (!mounted) return;

      await result.fold(
        (failure) async {
          final message = failure.message.trim().isEmpty
              ? context.loc.errorLoadingData
              : failure.message;
          AppSnackBar.show(
            context: context,
            message: message,
            variant: AppSnackBarVariant.error,
          );
        },
        (_) async {
          if (!mounted) return;
          setState(() {
            _items = _items.where((entry) => entry.id != item.id).toList();
            _didMutate = true;
          });
          if (!mounted) return;
          AppSnackBar.show(
            context: context,
            message: context.loc.profilePortfolioDeleted,
            variant: AppSnackBarVariant.success,
          );
        },
      );
    } catch (_) {
      if (!mounted) return;
      AppSnackBar.show(
        context: context,
        message: context.loc.errorLoadingData,
        variant: AppSnackBarVariant.error,
      );
    } finally {
      await _setSubmitting(false);
    }
  }

  Future<void> _openFullGallery({
    required List<PortfolioItemEntity> items,
    required int initialIndex,
  }) async {
    final pageController = PageController(initialPage: initialIndex);
    var currentIndex = initialIndex;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog.fullscreen(
              backgroundColor: Colors.black,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: pageController,
                    itemCount: items.length,
                    onPageChanged: (value) {
                      setDialogState(() {
                        currentIndex = value;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Center(
                        child: InteractiveViewer(
                          child: CachedNetworkImage(
                            imageUrl: items[index].imageUrl,
                            fit: BoxFit.contain,
                            errorWidget: (_, _, _) => Icon(
                              Icons.broken_image_outlined,
                              color: Colors.white70,
                              size: 42.r,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  SafeArea(
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: IconButton(
                        onPressed: () => Navigator.of(dialogContext).pop(),
                        icon: Icon(
                          Icons.close_rounded,
                          color: Colors.white,
                          size: 26.r,
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Align(
                      alignment: AlignmentDirectional.topCenter,
                      child: Container(
                        margin: EdgeInsets.only(top: 8.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(999.r),
                        ),
                        child: Text(
                          '${currentIndex + 1}/${items.length}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Cairo',
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    pageController.dispose();
  }

  Future<ImageSource?> _showImageSourcePicker() {
    return showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: Icon(Icons.camera_alt_outlined, size: 20.r),
                  title: Text(context.loc.profileChooseCamera),
                  onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
                ),
                ListTile(
                  leading: Icon(Icons.photo_library_outlined, size: 20.r),
                  title: Text(context.loc.profileChooseGallery),
                  onTap: () =>
                      Navigator.of(sheetContext).pop(ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<String?> _showTitleDialog() async {
    var titleValue = '';

    return showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.loc.descInputLabel),
          content: TextField(
            autofocus: true,
            maxLines: 1,
            onChanged: (value) {
              titleValue = value;
            },
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 13.sp,
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
            decoration: InputDecoration(
              hintText: context.loc.profilePortfolioDescriptionHint,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(context.loc.profileCancel),
            ),
            ElevatedButton(
              onPressed: () =>
                  Navigator.of(dialogContext).pop(titleValue.trim()),
              child: Text(context.loc.profileSave),
            ),
          ],
        );
      },
    );
  }

  Future<bool?> _showDeleteConfirmDialog() {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.loc.profilePortfolioDeleteConfirmTitle),
          content: Text(context.loc.profilePortfolioDeleteConfirmMessage),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(context.loc.profileCancel),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(
                context.loc.profileDeleteAction,
                style: const TextStyle(color: AppColors.danger),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _setSubmitting(bool value) async {
    if (!mounted) return;
    setState(() {
      _isSubmitting = value;
    });
  }
}

class _PortfolioGridCard extends StatelessWidget {
  final PortfolioItemEntity item;
  final VoidCallback onTap;
  final VoidCallback? onDelete;

  const _PortfolioGridCard({
    required this.item,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
              onTap: onTap,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(12.r)),
                    child: CachedNetworkImage(
                      imageUrl: item.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => Container(
                        color: AppColors.surfaceVariant,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.image_outlined,
                          color: AppColors.textHint,
                          size: 26.r,
                        ),
                      ),
                      errorWidget: (_, _, _) => Container(
                        color: AppColors.surfaceVariant,
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: AppColors.textHint,
                          size: 26.r,
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    top: 8.h,
                    end: 8.w,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                      child: IconButton(
                        onPressed: onDelete,
                        icon: Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.white,
                          size: 18.r,
                        ),
                        constraints: BoxConstraints(
                          minWidth: 32.w,
                          minHeight: 32.h,
                        ),
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
            child: Text(
              (item.description ?? '').trim().isEmpty
                  ? context.loc.untitledPortfolioItem
                  : item.description!.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ManagePortfolioEmptyState extends StatelessWidget {
  final String message;

  const _ManagePortfolioEmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.photo_library_outlined,
              color: AppColors.textHint,
              size: 38.r,
            ),
            SizedBox(height: 10.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ManagePortfolioErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const _ManagePortfolioErrorState({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: AppColors.danger,
              size: 42.r,
            ),
            SizedBox(height: 12.h),
            Text(
              context.loc.errorLoadingData,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
                fontFamily: 'Cairo',
              ),
            ),
            SizedBox(height: 12.h),
            OutlinedButton(
              onPressed: onRetry,
              child: Text(context.loc.retryBtn),
            ),
          ],
        ),
      ),
    );
  }
}
