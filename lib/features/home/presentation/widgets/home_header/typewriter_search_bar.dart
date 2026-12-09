import 'dart:math';
import 'package:flutter/material.dart';
import 'package:slyce/shared/app_colors.dart';

class TypewriterSearchBar extends StatefulWidget {

  const new({super.key});

  @override
  State<TypewriterSearchBar> createState() => _TypewriterSearchBarState();
}

class _TypewriterSearchBarState extends State<TypewriterSearchBar> with WidgetsBindingObserver {

  static const _hints = [
    'Craving something light?',
    'Explore healthy bowls...',
    'Post-workout high protein',
  ];

  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  final _random = Random();

  String _text = '';
  int _lastIndex = -1;
  bool _keyboardWasOpen = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _focusNode.addListener(() => setState(() {}));
    _run();
  }

  @override
  void didChangeMetrics() {
    final bottom = View.of(context).viewInsets.bottom;
    final keyboardOpen = bottom > 0;
    if (_keyboardWasOpen && !keyboardOpen && _focusNode.hasFocus) {
      _focusNode.unfocus();
    }
    _keyboardWasOpen = keyboardOpen;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  String _nextHint() {
    int i;
    do {
      i = _random.nextInt(_hints.length);
    } while (i == _lastIndex && _hints.length > 1);
    _lastIndex = i;
    return _hints[i];
  }

  Future<void> _run() async {
    while (mounted) {
      if (_focusNode.hasFocus) {
        await Future.delayed(const Duration(milliseconds: 200));
        continue;
      }

      final hint = _nextHint();

      for (var i = 1; i <= hint.length; i++) {
        if (!mounted) return;
        setState(() => _text = hint.substring(0, i));
        await Future.delayed(const Duration(milliseconds: 30));
      }

      await Future.delayed(const Duration(seconds: 4));

      for (var i = hint.length - 1; i >= 0; i--) {
        if (!mounted) return;
        setState(() => _text = hint.substring(0, i));
        await Future.delayed(const Duration(milliseconds: 30));
      }

      await Future.delayed(const Duration(milliseconds: 400));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: SearchBar(
        controller: _controller,
        focusNode: _focusNode,
        onTapOutside: (_) => _focusNode.unfocus(),
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 10.0),
        ),
        backgroundColor: WidgetStateProperty.all(AppColors.cream),
        textStyle: WidgetStateProperty.all(
          const TextStyle(color: AppColors.charcoal, fontSize: 13),
        ),
        hintStyle: WidgetStateProperty.all(
          const TextStyle(
            color: AppColors.charcoal,
            fontWeight: FontWeight.w500,
            fontSize: 13,
          ),
        ),
        elevation: WidgetStateProperty.all(0.0),
        hintText: _focusNode.hasFocus ? '' : _text,
        leading: const Icon(
          Icons.search_outlined,
          color: AppColors.charcoal,
        ),
      ),
    );
  }
}