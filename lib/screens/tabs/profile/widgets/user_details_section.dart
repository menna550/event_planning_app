import 'package:event_planning_app/core/imports.dart';

class UserDetailsSection extends StatelessWidget {
  const UserDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.height * 0.18,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(64)),
          color: AppColors.purpleColor),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Image.asset(AppImages.routeImage),
          Container(
            clipBehavior: Clip.antiAlias,
            height: context.height * 0.13,
            width: context.width * 0.3,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(1000),
                bottomLeft: Radius.circular(1000),
                bottomRight: Radius.circular(1000),
                ),
            ),
            child:
            UserDM.currentUser?.imageUrl != null ?
            Image.network(UserDM.currentUser!.imageUrl!,fit: BoxFit.cover,):
              Image.asset(AppImages.defaultImage,fit: BoxFit.cover,)
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(UserDM.currentUser?.name ?? '', style: AppTextStyle.bold24),
                const SizedBox(width: 10),
                Text(UserDM.currentUser?.email ?? '',
                    style: AppTextStyle.medium16 ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
