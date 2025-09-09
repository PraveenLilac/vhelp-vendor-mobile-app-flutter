import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/theme/text_styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/extentions.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/login/login_screen.dart';
import 'package:vhelp_vendor_mobile_app_flutter/presentation/authentication/otp/otp_screen.dart';
import '../../../application/bloc/authentication/authentication_bloc.dart';
import '../../../application/core/route/app_route.dart';
import '../../../application/core/theme/colors.dart';
import '../../../application/core/theme/diamentions.dart';
import '../../../application/core/utils/dimensions.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_material_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/header.dart';
import '../../widgets/mob_text_field.dart';
import '../phone/phone_screen.dart';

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
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {},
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
                            MobTextField(),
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
                          context
                              .read<AuthenticationBloc>()
                              .add(const Circle());
                          CustomNavigator.navigate(const OtpScreen());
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
