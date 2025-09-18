import 'package:admin_dashboard/color.dart';
import 'package:admin_dashboard/controller/login_controller.dart';
import 'package:admin_dashboard/services/auth_service.dart';
import 'package:admin_dashboard/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  late LoginController loginController;
  bool isLogin = true;
  final _authService = AuthService();
  final _formKey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();
    loginController = Get.put(LoginController());
  }

  @override
  void dispose() {
    //  nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _submit() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (isLogin) {
      await _authService.login(email, password);
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    // LoginController loginController = Get.find<LoginController>();
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        resizeToAvoidBottomInset: false,
        body: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              return _buildLargeScreen(size, loginController);
            } else {
              return Container(
                // decoration: BoxDecoration(
                //   gradient: LinearGradient(
                //     colors: [
                //       AppColors.primary.withOpacity(0.8),
                //       AppColors.primaryLight.withOpacity(0.7),
                //       AppColors.primaryDark.withOpacity(0.9),
                //     ],
                //     begin: Alignment.topLeft,
                //     end: Alignment.bottomRight,
                //   ),
                // ),
                child: _buildSmallScreen(size, loginController),
              );
            }
          },
        ),
      ),
    );
  }

  /// For large screens
  Widget _buildLargeScreen(Size size, LoginController loginController) {
    return Row(
      children: [
        Expanded(
          flex: 4,
          child: Lottie.asset(
            'assets/animation/login.json',
            height: size.height * 0.6,
            width: double.infinity,
            fit: BoxFit.fill,
          ),
        ),
        SizedBox(width: size.width * 0.06),
        Expanded(
          flex: 5,
          child: Container(child: _buildMainBody(size, loginController)),
        ),
      ],
    );
  }

  /// For Small screens
  Widget _buildSmallScreen(Size size, LoginController simpleUIController) {
    return Center(child: _buildMainBody(size, simpleUIController));
  }

  /// Main Body
  Widget _buildMainBody(Size size, LoginController simpleUIController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: size.width > 600
          ? MainAxisAlignment.center
          : MainAxisAlignment.start,
      children: [
        // size.width > 600
        //     ? Container()
        //     : Lottie.asset(
        //         'assets/image/icon/wave.json',
        //         height: size.height * 0.2,
        //         width: size.width,
        //         fit: BoxFit.fill,
        //       ),
        SizedBox(height: size.height * 0.03),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text('Login', style: loginTitleStyle(size)),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.only(left: 20.0),
          child: Text('Welcome Back!', style: loginSubtitleStyle(size)),
        ),
        SizedBox(height: size.height * 0.03),
        Padding(
          padding: const EdgeInsets.only(left: 20.0, right: 20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                /// username or Gmail
                TextFormField(
                  style: textFormFieldStyle(),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    hintText: 'Username or Gmail',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                    ),
                  ),
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  // The validator receives the text that the user has entered.
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter email';
                    }
                    // else if (value.length < 4) {
                    //   return 'at least enter 4 characters';
                    // } else if (value.length > 13) {
                    //   return 'maximum character is 13';
                    // }
                    return null;
                  },
                ),
                // SizedBox(
                //   height: size.height * 0.02,
                // ),
                // TextFormField(
                //   controller: emailController,
                //   decoration: const InputDecoration(
                //     prefixIcon: Icon(Icons.email_rounded),
                //     hintText: 'gmail',
                //     border: OutlineInputBorder(
                //       borderRadius: BorderRadius.all(Radius.circular(15)),
                //     ),
                //   ),
                //   // The validator receives the text that the user has entered.
                //   validator: (value) {
                //     if (value == null || value.isEmpty) {
                //       return 'Please enter gmail';
                //     } else if (!value.endsWith('@gmail.com')) {
                //       return 'please enter valid gmail';
                //     }
                //     return null;
                //   },
                // ),
                SizedBox(height: size.height * 0.02),

                /// password
                Obx(
                  () => TextFormField(
                    style: textFormFieldStyle(),
                    controller: passwordController,
                    obscureText: simpleUIController.isObscure.value,
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.lock_open),
                      suffixIcon: IconButton(
                        icon: Icon(
                          simpleUIController.isObscure.value
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          simpleUIController.isObscureActive();
                        },
                      ),
                      hintText: 'Password',
                      border: const OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                      ),
                    ),
                    // The validator receives the text that the user has entered.
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter some text';
                      } else if (value.length < 7) {
                        return 'at least enter 6 characters';
                      } else if (value.length > 13) {
                        return 'maximum character is 13';
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: size.height * 0.02),

                /// Login Button
                loginButton(),
                SizedBox(height: size.height * 0.03),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Login Button
  Widget loginButton() {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.all(AppColors.primary),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _submit();
          }
        },
        child: const Text('Login', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
