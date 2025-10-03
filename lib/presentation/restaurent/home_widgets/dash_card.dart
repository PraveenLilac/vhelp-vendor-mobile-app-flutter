import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/domain/utils/colors.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';

class RestDashActive extends StatefulWidget {
  const RestDashActive({super.key});

  @override
  State<RestDashActive> createState() => _RestDashActiveState();
}

class _RestDashActiveState extends State<RestDashActive> {
  bool isActive = true; // Initial state: Active

  void toggleSwitch() {
    final newActive = !isActive;
    setState(() {
      isActive = newActive;
    });
    context
        .read<HomeBlocBloc>()
        .add(HomeBlocEvent.changeVendorStatus(newActive ? 1 : 0));
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<HomeBlocBloc>();
    isActive = bloc.state.vendorActive;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Dashboard',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: const Color(0xff001942),
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.lightGreen.withOpacity(0.1)
                      : Colors.grey.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  isActive ? 'Active' : 'Inactive',
                  style: TextStyle(
                    fontSize: 14,
                    color: isActive ? AppColors.lightGreen : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: context.watch<HomeBlocBloc>().state.loading
                    ? null
                    : toggleSwitch,
                child: Container(
                  width: 50,
                  height: 28,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: isActive ? AppColors.lightGreen : Colors.grey[300],
                  ),
                  child: AnimatedAlign(
                    alignment:
                        isActive ? Alignment.centerRight : Alignment.centerLeft,
                    duration: const Duration(milliseconds: 200),
                    child: Container(
                      width: 24,
                      height: 24,
                      margin: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: context.watch<HomeBlocBloc>().state.loading
                            ? Colors.white.withOpacity(0.6)
                            : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
