import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pinput/pinput.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/theme/text_styles.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/core/utils/extentions.dart';
import '../../../application/bloc/authentication/authentication_bloc.dart';
import '../../../application/core/route/app_route.dart';
import '../../../application/core/theme/colors.dart';
import '../../../application/core/theme/diamentions.dart';
import '../../../application/core/utils/dimensions.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_material_button.dart';
import '../../widgets/custom_textfield.dart';
import '../../widgets/header.dart';
import '../phone/phone_screen.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final pincodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocConsumer<AuthenticationBloc, AuthenticationState>(
        listener: (context, state) {},
        // listenWhen: (previous, current) => current.successOption.isSome(),
        builder: (context, state) {
          return Scaffold(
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
                          "Verification Code",
                          style: heading1.copyWith(
                              color: Theme.of(context).shadowColor,
                              fontSize: Dimensions.fontSizeOverLarge),
                        ),
                        SizedBox(height: Dimensions.PADDING_SIZE_SMALL),
                        Text(
                          "Send to your mobile number",
                          style: caption.copyWith(
                              color: Theme.of(context).hintColor,
                              fontSize: Dimensions.fontSizeDefault),
                        ),
                        SizedBox(height: Dimensions.PADDING_SIZE_LARGE),
                        Pinput(
                          onChanged: (value) {
                            context
                                .read<AuthenticationBloc>()
                                .add(OtpChanged(value));
                          },
                          forceErrorState: state.otpErrorText != null,
                          errorText: state.otpErrorText,
                          controller: pincodeController,
                          length: 4,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          validator: context
                              .read<AuthenticationBloc>()
                              .pinValidation,
                          defaultPinTheme: PinTheme(
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      color: ColorResources.grey))),
                          focusedPinTheme: PinTheme(
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      color: ColorResources.anotherGreen))),
                          errorPinTheme: PinTheme(
                              width: 100,
                              height: 80,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(color: Colors.red))),
                        ),
                        Spacer(),
                        Center(
                          child: BlocBuilder<AuthenticationBloc,
                              AuthenticationState>(
                            builder: (context, state) {
                              return (state.countdownSeconds > 0)
                                  ? RichText(
                                      textAlign: TextAlign.center,
                                      text: TextSpan(
                                        text: 'Resend in ',
                                        style: caption.copyWith(
                                            color: ColorResources.black,
                                            fontSize:
                                                Dimensions.fontSizeSmall),
                                        children: <TextSpan>[
                                          TextSpan(
                                            text:
                                                ' ${state.countdownSeconds}s',
                                            style: caption.copyWith(
                                                color: ColorResources.anotherGreen,
                                                fontSize: Dimensions
                                                    .fontSizeSmall),
                                          ),
                                        ],
                                      ),
                                    )
                                  : GestureDetector(
                                      onTap: () {
                                        context
                                            .read<AuthenticationBloc>()
                                            .add(AuthenticationEvent
                                                .resendOtp());
                                      },
                                      child: Text(
                                        "Resend OTP",
                                        style: caption.copyWith(
                                          color: ColorResources.black,
                                          fontSize:
                                              Dimensions.fontSizeSmall,
                                        ),
                                      ),
                                    );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ))),
            bottomNavigationBar: Padding(
              padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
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
                      context.read<AuthenticationBloc>().add(const Circle());
                    },
                    color: ColorResources.teal,
                    widget: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (state.loading)
                          const CupertinoActivityIndicator(
                            color: ColorResources.secondary,
                          )
                        else
                          Text(
                            'Continue',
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
          );
        });
  }
}
