import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const UserDetailsSection(),
            ButtonSection(
              title: context.text.language,
              buttonText: context.text.english,
              onPressed: () {},
            ),
            const SizedBox(height: 16),
            ButtonSection(
              title: context.text.theme,
              buttonText: context.text.darl,
              onPressed: () {},
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.redColor,
                      padding: const EdgeInsets.all(16)),
                  onPressed: () async {
                    await FirebaseAuthentication.signOut(context, AppRoutes.loginScreen);
                  },
                  child: Row(
                    children: [
                      const Icon(
                        Icons.exit_to_app_sharp,
                        size: 30,
                        color: AppColors.whiteColor,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        context.text.logout,
                        style: AppTextStyle.regular20,
                      )
                    ],
                  )),
            )
          ],
        ),
      ),
    );
  }
}
