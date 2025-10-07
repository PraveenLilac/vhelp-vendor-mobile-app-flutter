import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dropdown_alert/model/data_alert.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/theme/text_styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/extentions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/register/register_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/restaurent/bottom_navbar/bottom_nav_bar.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/snackbar/custom_snackbar.dart';
import '../../../application/bloc/authentication/authentication_bloc.dart';
import '../../../application/core/route/app_route.dart';
import '../../../application/core/theme/colors.dart';
import '../../../application/core/utils/dimensions.dart';
import '../../../application/core/utils/alert_dialog.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_material_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/header.dart';
import '../phone/phone_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // late TextEditingController emailController;
  // late TextEditingController passwordController;
  // late FocusNode emailFocusNode;
  // late FocusNode passwordFocusNode;
  bool obscureText = true;
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {
          state.loginResult.fold(
            () {},
            (result) => result.fold(
              (failure) {
                String errorMessage = 'Login failed';
                failure.when(
                  serverFailure: (errorMsg) => errorMessage = errorMsg,
                  alredyExists: (errorMsg) => errorMessage = errorMsg,
                  dataNotFount: (errorMsg) => errorMessage = errorMsg,
                  invalidPhoneNumber: (errorMsg) => errorMessage = errorMsg,
                  pickFailed: (errorMsg) => errorMessage = errorMsg,
                  authenticationFailure: (errorMsg) => errorMessage = errorMsg,
                  userNotFount: (errorMsg) => errorMessage = errorMsg,
                  videoPlayerFailure: (errorMsg) => errorMessage = errorMsg,
                  getWatermarkFailure: (errorMsg) => errorMessage = errorMsg,
                  customError: (errorMsg) => errorMessage = errorMsg,
                  genericError: (errorMsg) => errorMessage = errorMsg,
                );
                CustomAlertDialog.showCustomDialog(
                  title: 'Login Failed',
                  subtitle: errorMessage,
                  typeAlert: TypeAlert.error,
                );
              },
              (loginResponse) {
                showCustomSnackBar(
                    text: "Sucess", context: context, isError: false);
                // Navigate to dashboard after successful login
                CustomNavigator.navigate(MaidDashboardScreen());
              },
            ),
          );
        },
        listenWhen: (previous, current) => current.loginResult.isSome(),
        builder: (context, state) {
          return PopScope(
              canPop: false,
              onPopInvoked: (didPop) {
                if (didPop) {
                  return;
                }
              },
              child: Scaffold(
                backgroundColor: ColorResources.bgGrey,
                body: SafeArea(
                    child: Form(
                        child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      child: HeaderView(
                        loginImage: 'assets/images/login.svg',
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        height: height / 1.65,
                        width: width,
                        padding:
                            EdgeInsets.all(Dimensions.PADDING_SIZE_DEFAULT),
                        decoration: BoxDecoration(
                            color: ColorResources.white,
                            borderRadius: BorderRadius.only(
                                topLeft:
                                    Radius.circular(Dimensions.RADIUS_LARGE),
                                topRight:
                                    Radius.circular(Dimensions.RADIUS_LARGE))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            Text(
                              "Login to",
                              style: heading1.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeOverLarge),
                            ),
                            Text(
                              "Your Account",
                              style: heading1.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeOverLarge),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            Text(
                              "Join us to explore a range of features designed to enhance your experience.",
                              style: caption.copyWith(
                                  color: Theme.of(context).hintColor,
                                  fontSize: Dimensions.fontSizeDefault),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                            CustomTextFormField(
                              fontStyle: FontStyle.normal,
                              fontSize: 14,
                              hintText: 'Email Address',
                              // failure: state.mail.getFailure,
                              autovalidateMode: state.autovalidateMode,
                              onChanged: (value) {
                                context.read<AuthenticationBloc>().add(
                                      EmailChanged(value),
                                    );
                              },
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                            CustomTextFormField(
                              fontSize: 14,
                              obscureText: obscureText,
                              trailingPosition: 0,
                              width: context.getSize.width - 108,
                              fontStyle: FontStyle.normal,
                              hintText: 'Enter Password',
                              // failure: state.password.getFailure,
                              autovalidateMode: state.autovalidateMode,
                              onChanged: (value) {
                                context.read<AuthenticationBloc>().add(
                                      PasswordChanged(value),
                                    );
                              },
                              trailing: CustomMaterialButton(
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                                child: Icon(
                                  !obscureText
                                      ? Icons.remove_red_eye
                                      : CupertinoIcons.eye_slash_fill,
                                  color: ColorResources.grey,
                                ),
                              ),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                            GestureDetector(
                              onTap: () {
                                CustomNavigator.navigate(const PhoneScreen());
                              },
                              child: Container(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "Login with mobile number",
                                  style: caption.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: ColorResources.grey,
                                      fontSize: Dimensions.fontSizeDefault),
                                ),
                              ),
                            ),
                            Spacer(),
                            Center(
                              child: GestureDetector(
                                onTap: () async {
                                  CustomNavigator.navigate(
                                      const RegisterScreen());
                                },
                                child: Text(
                                  "Register Account",
                                  style: caption.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.teal,
                                      fontSize: Dimensions.fontSizeDefault),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ))),
                bottomNavigationBar: Padding(
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: Container(
                    height: 78,
                    padding: const EdgeInsets.only(
                        left: 15, right: 15, bottom: 18, top: 5),
                    decoration: const BoxDecoration(
                      color: ColorResources.secondary,
                    ),
                    child: SizedBox(
                      height: 5,
                      width: double.infinity,
                      child: CustomButton(
                        onPress: () {
                          context
                              .read<AuthenticationBloc>()
                              .add(const EmailLoginPressed());
                        },
                        color: AppColors.teal,
                        widget: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (state.loading)
                              const CupertinoActivityIndicator(
                                color: ColorResources.secondary,
                              )
                            else
                              Text(
                                'Login',
                                style: rubik600.copyWith(
                                  color: ColorResources.secondary,
                                  fontSize: 16,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ));
        });
  }
}
