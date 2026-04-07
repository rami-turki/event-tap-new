import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

class AuthTextFormField extends StatefulWidget {
  final String labelText;
  final IconData prefixIcon;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;

  const AuthTextFormField({
    super.key,
    required this.labelText,
    required this.prefixIcon,
    this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap,
  });

  @override
  State<AuthTextFormField> createState() => _AuthTextFormFieldState();
}

class _AuthTextFormFieldState extends State<AuthTextFormField>
    with SingleTickerProviderStateMixin {
  late final FocusNode _focusNode;
  late final AnimationController _animController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _glowAnim;

  bool _isFocused = false;
  bool _hasText = false;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(_onFocusChange);

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _scaleAnim = Tween<double>(begin: 1.0, end: 1.02).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );

    _glowAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );

    _hasText = widget.controller?.text.isNotEmpty ?? false;
    widget.controller?.addListener(_onTextChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _animController.dispose();
    widget.controller?.removeListener(_onTextChange);
    super.dispose();
  }

  void _onFocusChange() {
    setState(() => _isFocused = _focusNode.hasFocus);
    if (_focusNode.hasFocus) {
      _animController.forward();
    } else {
      _animController.reverse();
    }
  }

  void _onTextChange() {
    final hasText = widget.controller?.text.isNotEmpty ?? false;
    if (hasText != _hasText) {
      setState(() => _hasText = hasText);
    }
  }

  Color get _borderColor {
    if (_hasError) return AppColors.deepRed;
    if (_isFocused) return AppColors.deepPink;
    if (_hasText) return AppColors.hotPink.withValues(alpha: 0.6);
    return AppColors.lightGray;
  }

  Color get _iconColor {
    if (_hasError) return AppColors.deepRed;
    if (_isFocused) return AppColors.deepPink;
    if (_hasText) return AppColors.hotPink;
    return AppColors.gray;
  }

  Color get _labelColor {
    if (_hasError) return AppColors.deepRed;
    if (_isFocused) return AppColors.deepPink;
    return AppColors.gray;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnim.value,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: _isFocused
                      ? AppColors.deepPink.withValues(alpha: 0.18 * _glowAnim.value)
                      : Colors.transparent,
                  blurRadius: 16 * _glowAnim.value,
                  spreadRadius: 2 * _glowAnim.value,
                  offset: const Offset(0, 4),
                ),
                BoxShadow(
                  color: _hasError
                      ? AppColors.deepRed.withValues(alpha: 0.15)
                      : Colors.black.withValues(alpha: 0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: child,
          ),
        );
      },
      child: TextFormField(
        controller: widget.controller,
        focusNode: _focusNode,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.primary,
        ),
        cursorColor: AppColors.deepPink,
        cursorWidth: 2.2,
        cursorRadius: const Radius.circular(2),
        validator: (value) {
          final result = widget.validator?.call(value);
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              setState(() => _hasError = result != null);
            }
          });
          return result;
        },
        decoration: InputDecoration(
          labelText: widget.labelText,
          labelStyle: TextStyle(
            color: _labelColor,
            fontWeight: _isFocused ? FontWeight.w600 : FontWeight.w400,
            fontSize: 15,
          ),
          floatingLabelStyle: TextStyle(
            color: _labelColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
          filled: true,
          fillColor: _isFocused
              ? AppColors.lightPink.withValues(alpha: 0.12)
              : AppColors.lightWhite,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 18,
          ),
          prefixIcon: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: _isFocused ? 1.0 : 0.0),
            duration: const Duration(milliseconds: 200),
            builder: (context, value, child) {
              return Container(
                padding: const EdgeInsets.only(left: 14, right: 10),
                child: Transform.scale(
                  scale: 1.0 + (value * 0.12),
                  child: Icon(
                    widget.prefixIcon,
                    color: Color.lerp(AppColors.gray, _iconColor, value),
                    size: 22,
                  ),
                ),
              );
            },
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 52,
            minHeight: 48,
          ),
          suffixIcon: widget.suffixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: widget.suffixIcon,
                )
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: _borderColor,
              width: 1.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.deepPink,
              width: 2.2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.deepRed,
              width: 1.8,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.deepRed,
              width: 2.2,
            ),
          ),
          errorStyle: TextStyle(
            color: AppColors.deepRed,
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}
