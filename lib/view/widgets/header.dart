import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';



class HeaderView extends StatelessWidget {
  final String loginImage;
  final String? back;
  const HeaderView({super.key, required this.loginImage, this.back});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Container(
      height: height / 3.5,
      child: Stack(
      children: [
          Positioned(
              left: 15,
              top: 15,
              child: back == null
                  ? Container()
                  : GestureDetector(
                      onTap: () {
                        GoRouter.of(context).pushNamed('login');
                      },
                      child: SvgPicture.asset(
                        back ?? "",
                      ),
                    )),
          Positioned(
              right: 0,
              left: 0,
              bottom: 0,
              child: SvgPicture.asset('assets/icons/line.svg',)),
          Positioned(
              right: width * 0.21,
              top: height * 0.07,
              child: SvgPicture.asset("assets/icons/car.svg",)),
          Positioned(
            left: width * 0.05,
            bottom: 0,
            child: SvgPicture.asset(loginImage,),
          ),
        ],
      ),
    );
  }
}
