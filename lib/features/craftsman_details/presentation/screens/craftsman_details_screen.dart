import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:harafi/shared/widgets/app_button.dart';

class CraftsmanDetailsScreen extends StatelessWidget {
  final String id;
  const CraftsmanDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(
          loc.craftsmanProfile,
          style: const TextStyle(color: AppTheme.textPrimary),
        ),
        centerTitle: true,
        backgroundColor: AppTheme.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppTheme.textPrimary),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: AppButton(text: loc.bookNow, onPressed: () {}),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 24.h),
            Center(
              child: Container(
                width: 120.r,
                height: 120.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.border,
                  image: const DecorationImage(
                    image: AssetImage(
                      'assets/images/craftsman_placeholder.png',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.person, size: 64, color: AppTheme.surface),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'أحمد محمد (مثال)',
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'سباك ممتاز',
              style: TextStyle(
                fontSize: 16.sp,
                color: AppTheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 32.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatCard(
                  title: loc.completedJobs,
                  value: '120+',
                  icon: Icons.handyman_rounded,
                ),
                _StatCard(
                  title: loc.reviews,
                  value: '4.8',
                  icon: Icons.star_rounded,
                  isRating: true,
                ),
              ],
            ),
            SizedBox(height: 48.h),
            // Placeholder for portfolio...
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                loc.completedJobs,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16.w,
                mainAxisSpacing: 16.h,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: const Center(
                    child: Icon(Icons.image_outlined, color: AppTheme.border),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final bool isRating;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    this.isRating = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140.w,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: isRating ? Colors.orange : AppTheme.primary,
            size: 32.r,
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            title,
            style: TextStyle(fontSize: 12.sp, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}
