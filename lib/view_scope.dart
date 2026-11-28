import 'package:flutter/widgets.dart';
import 'package:prism_ui/metrics.dart';

enum ViewScopeAspect { size, isMobile, windowControls, listInsets }

class ViewScope extends InheritedModel<ViewScopeAspect> {
  const ViewScope({
    super.key,
    required this.size,
    required this.isMobile,
    this.windowControls = Size.zero,
    required super.child,
  });

  final Size size;
  final bool isMobile;

  /// Caption controls the window draws over a page's top trailing corner.
  final Size windowControls;

  static const double _mobileBreakpoint = 600;

  static ViewScope? _maybeOf(BuildContext context, ViewScopeAspect aspect) =>
      InheritedModel.inheritFrom<ViewScope>(context, aspect: aspect);

  static Size sizeOf(BuildContext context) =>
      _maybeOf(context, ViewScopeAspect.size)?.size ??
      MediaQuery.sizeOf(context);

  static bool isMobileOf(BuildContext context, {bool listen = true}) {
    if (listen) {
      return _maybeOf(context, ViewScopeAspect.isMobile)?.isMobile ??
          MediaQuery.sizeOf(context).width < _mobileBreakpoint;
    }
    final scope = context.getInheritedWidgetOfExactType<ViewScope>();
    if (scope != null) {
      return scope.isMobile;
    }
    final size =
        context.getInheritedWidgetOfExactType<MediaQuery>()?.data.size ??
        Size.zero;
    return size.width < _mobileBreakpoint;
  }

  static ListInsets? listInsetsOf(BuildContext context) =>
      InheritedModel.inheritFrom<ViewScope>(
        context,
        aspect: ViewScopeAspect.listInsets,
      )?.listInsets;

  ListInsets get listInsets => ListInsets.forWidth(size.width);

  static Size windowControlsOf(BuildContext context) =>
      _maybeOf(context, ViewScopeAspect.windowControls)?.windowControls ??
      Size.zero;

  @override
  bool updateShouldNotify(ViewScope oldWidget) =>
      size != oldWidget.size ||
      isMobile != oldWidget.isMobile ||
      windowControls != oldWidget.windowControls;

  @override
  bool updateShouldNotifyDependent(
    ViewScope oldWidget,
    Set<ViewScopeAspect> dependencies,
  ) => dependencies.any(
    (aspect) => switch (aspect) {
      ViewScopeAspect.size => size != oldWidget.size,
      ViewScopeAspect.isMobile => isMobile != oldWidget.isMobile,
      ViewScopeAspect.windowControls =>
        windowControls != oldWidget.windowControls,
      ViewScopeAspect.listInsets => listInsets != oldWidget.listInsets,
    },
  );
}
