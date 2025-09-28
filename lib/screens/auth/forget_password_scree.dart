import 'package:event_planning_app/core/imports.dart';
import 'package:event_planning_app/core/utils/context_extension.dart';

class ForgetPasswordScree extends StatefulWidget {
  const ForgetPasswordScree({super.key});

  @override
  State<ForgetPasswordScree> createState() => _ForgetPasswordScreeState();
}

class _ForgetPasswordScreeState extends State<ForgetPasswordScree> {
  final TextEditingController _emailController = TextEditingController();
  final GlobalKey<FormState> _formState = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(context.text.reset_password, style: AppTextStyle.regular22),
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
                    AppImages.forgetPassImage,
                    height: context.height * 0.4,
                  ),
                  const SizedBox(height: 24),
                  CustomTextFormField(
                    controller: _emailController,
                    text: context.text.email,
                    textColor: AppColors.whiteColor,
                    icon: AppImages.emailIcon,
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Please enter your email";
                      }if(!RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+').hasMatch(value)){
                        return "Enter valid email";
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(onPressed: (){
                    if(_formState.currentState!.validate()){
                      FirebaseAuthentication.changePassword(_emailController.text, context, AppRoutes.loginScreen);
                    }
                  }, child: Text(context.text.reset_password))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
