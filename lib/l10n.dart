import 'package:flutter/widgets.dart';

/// The text the components of this package show of their own. The app can
/// override it through a delegate registered on the app, or rely on the
/// built-in English/Chinese fallback.
abstract class UiLocalizations {
  static UiLocalizations of(BuildContext context) {
    final localizations = Localizations.of<UiLocalizations>(
      context,
      UiLocalizations,
    );
    if (localizations != null) {
      return localizations;
    }
    final locale = Localizations.maybeLocaleOf(context);
    return locale?.languageCode == 'zh' ? _zhFallback : _enFallback;
  }

  static const _enFallback = _DefaultUiLocalizations(zh: false);
  static const _zhFallback = _DefaultUiLocalizations(zh: true);

  String get back;

  String get cancel;

  String get clearSearch;

  String get close;

  String get copy;

  String get cut;

  String get dialog;

  String get hidePassword;

  String get more;

  String get noSearchResults;

  String get paste;

  String get reset;

  String get select;

  String get search;

  String get selectAll;

  String get showLess;

  String get showMore;

  String get showPassword;

  String get sort;

  String get submit;
}

class _DefaultUiLocalizations implements UiLocalizations {
  const _DefaultUiLocalizations({required this.zh});

  final bool zh;

  @override
  String get back => zh ? '返回' : 'Back';
  @override
  String get cancel => zh ? '取消' : 'Cancel';
  @override
  String get clearSearch => zh ? '清除搜索' : 'Clear search';
  @override
  String get close => zh ? '关闭' : 'Close';
  @override
  String get copy => zh ? '复制' : 'Copy';
  @override
  String get cut => zh ? '剪切' : 'Cut';
  @override
  String get dialog => zh ? '对话框' : 'Dialog';
  @override
  String get hidePassword => zh ? '隐藏密码' : 'Hide password';
  @override
  String get more => zh ? '更多' : 'More';
  @override
  String get noSearchResults => zh ? '无搜索结果' : 'No results';
  @override
  String get paste => zh ? '粘贴' : 'Paste';
  @override
  String get reset => zh ? '重置' : 'Reset';
  @override
  String get select => zh ? '选择' : 'Select';
  @override
  String get search => zh ? '搜索' : 'Search';
  @override
  String get selectAll => zh ? '全选' : 'Select all';
  @override
  String get showLess => zh ? '收起' : 'Show less';
  @override
  String get showMore => zh ? '展开' : 'Show more';
  @override
  String get showPassword => zh ? '显示密码' : 'Show password';
  @override
  String get sort => zh ? '排序' : 'Sort';
  @override
  String get submit => zh ? '提交' : 'Submit';
}
