import 'package:flutter/widgets.dart';
import 'package:prism_ui/color.dart';
import 'package:prism_ui/liquid_glass.dart';
import 'package:prism_ui/theme_data.dart';

/// Bridges a Material/GetX/Cupertino app into `prism_ui` with a single wrapper
/// providing `Theme`, `LiquidGlassScope`, and `LiquidGlassHost`.
class PrismBridge extends StatelessWidget {
  const PrismBridge({
    super.key,
    this.theme,
    this.colorScheme,
    this.seedColor,
    this.brightness,
    this.colorStyle = ColorStyle.soft,
    this.glassEnabled = true,
    this.glassQuality = LiquidGlassQuality.ultra,
    this.hostEnabled = true,
    required this.child,
  });

  final ThemeData? theme;
  final ColorScheme? colorScheme;
  final Color? seedColor;
  final Brightness? brightness;
  final ColorStyle colorStyle;
  final bool glassEnabled;
  final LiquidGlassQuality glassQuality;
  final bool hostEnabled;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final effectiveBrightness =
        brightness ?? MediaQuery.platformBrightnessOf(context);
    final effectiveScheme =
        colorScheme ??
        (seedColor != null
            ? seededColorScheme(
                seedColor: seedColor!,
                brightness: effectiveBrightness,
                style: colorStyle,
              )
            : null);
    final effectiveTheme =
        theme ??
        ThemeData(
          brightness: effectiveBrightness,
          colorScheme: effectiveScheme,
        );
    final result = LiquidGlassScope(
      enabled: glassEnabled,
      quality: glassQuality,
      child: hostEnabled
          ? LiquidGlassHost(enabled: glassEnabled, child: child)
          : child,
    );
    return Theme(data: effectiveTheme, child: result);
  }
}
