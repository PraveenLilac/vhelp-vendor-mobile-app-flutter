import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/media_query.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with AutomaticKeepAliveClientMixin {


  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) {
        GoRouter.of(context).pushNamed('login');
      }
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQueryUtil(context);
    super.build(context);
    return Scaffold(
        body: Container(
          child: Center(
            child: SizedBox(
                height: mediaQuery.height/1.8,
                width: mediaQuery.width/1.8,
                child:Image.asset('assets/icons/vhelp.png',) ),
          ),
        ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
