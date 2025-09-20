import 'dart:async';

import 'package:authentication_ui/common/theme/app_text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomElevatedButton extends StatefulWidget {
  final String message;
  final FutureOr<void> Function() function;
  final Color? color;
  const CustomElevatedButton({
    Key? key,
    required this.message,
    required this.function,
    this.color = Colors.white,
  }) : super(key: key);

  @override
  State<CustomElevatedButton> createState() => _CustomElevatedButtonState();
}

class _CustomElevatedButtonState extends State<CustomElevatedButton> {
  bool loading = false;
  double _scale = 1.0; // Manages the button's scale

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Listener(
        onPointerDown: (_) {
          setState(() => _scale = 0.95);
        },
        onPointerUp: (_) {
          setState(() => _scale = 1.0);
        },
        child: AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 150), // Animation speed
          curve: Curves.easeInOut,
          child: ElevatedButton(
            onPressed: () async {
              if (loading) return; // Prevent multiple taps while loading

              setState(() {
                loading = true;
              });

              await widget.function();

              // Ensure the widget is still mounted before updating state
              if (mounted) {
                setState(() {
                  loading = false;
                });
              }
            },
            style: ButtonStyle(
                side: const MaterialStatePropertyAll(
                    BorderSide(color: Colors.grey)),
                shape: MaterialStatePropertyAll(RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10))),
                fixedSize: const MaterialStatePropertyAll(Size.fromWidth(370)),
                padding: const MaterialStatePropertyAll(
                  EdgeInsets.symmetric(vertical: 20),
                ),
                backgroundColor: MaterialStatePropertyAll(widget.color)),
            child: loading
                ? CupertinoActivityIndicator(
                    color: Colors.white,
                  )
                : FittedBox(
                    child: Text(
                    widget.message,
                    style: AppTextTheme.semiboldwhite,
                  )),
          ),
        ),
      ),
    );
  }
}
