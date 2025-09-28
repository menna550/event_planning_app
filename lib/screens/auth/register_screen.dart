import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';
import 'package:event_planning_app/models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _rePasswordController = TextEditingController();
  final GlobalKey<FormState> _formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Text(context.text.register, style: AppTextStyle.regular22),
              backgroundColor: Colors.transparent,
              leading: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: const Icon(
                    Icons.arrow_back_rounded,
                    color: AppColors.purpleColor,
                  )),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Form(
                  key: _formState,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Image.asset(
                          AppImages.authLogo,
                          height: context.height * 0.3,
                        ),
                        CustomTextFormField(
                          controller: _nameController,
                          text: context.text.name,
                          textColor: AppColors.whiteColor,
                          icon: AppImages.person,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: _emailController,
                          text: context.text.email,
                          textColor: AppColors.whiteColor,
                          icon: AppImages.emailIcon,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (!RegExp(
                                    r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+')
                                .hasMatch(value)) {
                              return 'Please enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: _passwordController,
                          text: context.text.password,
                          textColor: AppColors.whiteColor,
                          icon: AppImages.lock,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (value.length < 9) {
                              return 'Password must be more than 9 digits';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        CustomTextFormField(
                          controller: _rePasswordController,
                          text: context.text.re_password,
                          textColor: AppColors.whiteColor,
                          icon: AppImages.lock,
                          obscureText: true,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your email';
                            }
                            if (value != _passwordController.text) {
                              return " Miss match";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                            onPressed: () {
                              if (_formState.currentState!.validate()) {
                                _register();
                              }
                            },
                            child: Text(context.text.create_acc)),
                        const SizedBox(height: 16),
                        CustomUnderlineText(
                          text: context.text.already_have_acc,
                          underlinedText: context.text.login,
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                        const SizedBox(height: 24),
                        const Center(
                            child: CustomSwitchButton(
                                image1: AppImages.lr, image2: AppImages.egypt))
                      ]),
                ),
              ),
            )));
  }

  void _register() {
    FirebaseAuthentication.signupWithEmailAndPassword(
        _nameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text.trim(),
        context,
        AppRoutes.bottomNavBarScreen);
  }
}
