import 'package:event_planning_app/core/imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formState = GlobalKey<FormState>();
  FirebaseAuthentication googleServices = FirebaseAuthentication();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formState,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    AppImages.authLogo,
                    height: context.height * 0.3,
                  ),
                  CustomTextFormField(
                    controller: _emailController,
                    text: context.text.email,
                    textColor: AppColors.whiteColor,
                    icon: AppImages.emailIcon,
                    validator: (value) {
                      if(value == null|| value.isEmpty){
                        return 'Please enter your email';
                      }
                      if(!RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+').hasMatch(value)){
                        return'Please enter a valid email';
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
                      if(value == null|| value.isEmpty){
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomUnderlineText(
                    underlinedText: context.text.forget_password,
                    onTap: () {
                      context.pushNamed(AppRoutes.forgetPasswordScreen);
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(onPressed: () {
                    if(_formState.currentState!.validate()){
                      FirebaseAuthentication.signinWithEmailAndPassword(_emailController.text, _passwordController.text, context, AppRoutes.bottomNavBarScreen);
                    }
                  }, child: Text(context.text.login)),
                  const SizedBox(height: 24),
                  CustomUnderlineText(
                    text: context.text.donot_have_acc,
                    underlinedText: context.text.create_acc,
                    onTap: () {
                      context.pushNamed(AppRoutes.registerScreen);
                    },
                  ),
                  const SizedBox(height: 24),
                  const CustomOrSection(),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () 
                    async
                    {
                      await googleServices.signInWithGoogle(context,page:AppRoutes.bottomNavBarScreen );
                      
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainDarkColor,
                        side: const BorderSide(color: AppColors.purpleColor)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(AppImages.googleLogo),
                        const SizedBox(width: 10),
                        Text(context.text.login_with_google, style: AppTextStyle.medium20),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Center(
                      child: CustomSwitchButton(
                          image1: AppImages.lr, image2: AppImages.egypt))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
