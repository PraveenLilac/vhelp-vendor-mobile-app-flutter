import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vhelp_vendor_mobile_app_flutter/application/bloc/home_bloc/home_bloc_bloc.dart';

class ConfirmationDialog extends StatefulWidget {
  final int initialSelectedIndex;
  final List<String> optionLabels;
  final VoidCallback onCancel;
  final ValueChanged<int> onContinue;

  const ConfirmationDialog({
    Key? key,
    this.initialSelectedIndex = 0,
    required this.optionLabels,
    required this.onCancel,
    required this.onContinue,
  })  : assert(optionLabels.length == 2),
        super(key: key);

  @override
  State<ConfirmationDialog> createState() => _ConfirmationDialogState();
}

class _ConfirmationDialogState extends State<ConfirmationDialog> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialSelectedIndex;
  }

  void _onOptionSelected(int index) {
    setState(() => _selectedIndex = index);

    // Dispatch event to HomeBlocBloc
    context.read<HomeBlocBloc>().add(HomeBlocEvent.updateReasonIndex(index));
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildOption(0, widget.optionLabels[0]),
            const SizedBox(height: 16),
            _buildOption(1, widget.optionLabels[1]),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: widget.onCancel,
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFFB6C6C)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Color(0xFFFB6C6C),
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => widget.onContinue(_selectedIndex),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF24B47E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.zero,
                        elevation: 0,
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(int index, String text) {
    final bool selected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onOptionSelected(index),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    selected ? const Color(0xFF24B47E) : Colors.grey.shade400,
                width: 2,
              ),
              color: selected ? const Color(0xFF24B47E) : Colors.transparent,
            ),
            child: selected
                ? const Icon(Icons.check, size: 14, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
