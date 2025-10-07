import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/theme/text_styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/login/login_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/otp/otp_screen.dart';
import '../../../application/bloc/authentication/authentication_bloc.dart';
import '../../../application/core/route/app_route.dart';
import '../../snackbar/custom_snackbar.dart';
import '../../../application/core/theme/colors.dart';
import '../../../application/core/utils/dimensions.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/header.dart';
import '../../widgets/mob_text_field.dart';

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  // late TextEditingController emailController;
  // late TextEditingController passwordController;
  // late FocusNode emailFocusNode;
  // late FocusNode passwordFocusNode;
  bool obscureText = true;
  final TextEditingController _mobileController = TextEditingController();
  String _mobileValue = '';
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    // use _mobileValue and controller instead of a local mobile var
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listenWhen: (previous, current) =>
            previous.otpRequested != current.otpRequested ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
            showCustomSnackBar(
              text: 'Failed',
              subtitle: state.errorMessage!,
              isError: true,
            );
          }
          if (state.otpRequested) {
            CustomNavigator.navigate(const OtpScreen());
            context
                .read<AuthenticationBloc>()
                .add(const AuthenticationEvent.clearOtpRequested());
          }
        },
        // listenWhen: (previous, current) => current.successOption.isSome(),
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
                              "Enter Your",
                              style: heading1.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeOverLarge),
                            ),
                            Text(
                              "Phone Number",
                              style: heading1.copyWith(
                                  color: Theme.of(context).shadowColor,
                                  fontSize: Dimensions.fontSizeOverLarge),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                            Text(
                              "Please log in to access your account.",
                              style: caption.copyWith(
                                  color: Theme.of(context).hintColor,
                                  fontSize: Dimensions.fontSizeDefault),
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                            MobTextField(
                              controller: _mobileController,
                              onChanged: (v) {
                                setState(() {
                                  _mobileValue = v;
                                });
                              },
                            ),
                            SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                            GestureDetector(
                              onTap: () {
                                CustomNavigator.navigate(const LoginScreen());
                              },
                              child: Container(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  "Login with email",
                                  style: caption.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: ColorResources.grey,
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
                          final toSend = (_mobileValue.isNotEmpty
                                  ? _mobileValue
                                  : _mobileController.text)
                              .replaceAll('+', '')
                              .trim();
                          if (toSend.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter mobile number'),
                              ),
                            );
                            return;
                          }
                          context.read<AuthenticationBloc>().add(
                                AuthenticationEvent.generateOtp(mobile: toSend),
                              );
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
                                'Get OTP',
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
