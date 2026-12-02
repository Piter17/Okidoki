import 'package:okidoki/presentation/presentation.dart';

class Values {
  factory Values(LayoutType layoutType, bool usesTouchInput) =>
      Values._internal(
        layoutType: layoutType,
        usesTouchInput: usesTouchInput,
        chatPadding: 16,
        spacing: 12,
        spacingS: 8,
        rightPaneWidth: 200,
        topBarHeight: 50,
        iconSizeL: 16,
        iconSizeXL: 24,
        borderS: 4,
        border: 8,
        borderL: 16,
        borderXL: 24,
        paddingS: 4,
        padding: 8,
        paddingL: 12,
        paddingXL: 16,
        framedPageLogoWidth: 180,
        framedPageMaxWidth: layoutType == .desktop ? 520 : 460,
        framedPageHorizontalPadding: switch (layoutType) {
          .desktop => 56,
          .tablet => 40,
          .phone => 20,
        },
        framedPageVerticalPadding: usesTouchInput ? 24 : 40,
        framedPagePanelPadding: usesTouchInput ? 24 : 32,
        framedPagePanelRadius: usesTouchInput ? 24 : 28,
        framedPageLogoGap: usesTouchInput ? 20 : 28,
        framedPageSectionGap: 20,
        framedPageOutsideLogoGap: 24,
        fadeInDuration: Duration(milliseconds: 200),
      );

  Values._internal({
    required this.layoutType,
    required this.usesTouchInput,
    required this.chatPadding,
    required this.spacing,
    required this.spacingS,
    required this.rightPaneWidth,
    required this.topBarHeight,
    required this.iconSizeL,
    required this.iconSizeXL,
    required double borderS,
    required double border,
    required double borderL,
    required double borderXL,
    required double paddingS,
    required double padding,
    required double paddingL,
    required double paddingXL,
    required this.framedPageLogoWidth,
    required this.framedPageMaxWidth,
    required this.framedPageHorizontalPadding,
    required this.framedPageVerticalPadding,
    required this.framedPagePanelPadding,
    required this.framedPagePanelRadius,
    required this.framedPageLogoGap,
    required this.framedPageSectionGap,
    required this.framedPageOutsideLogoGap,
    required this.fadeInDuration,
  }) : border = .circular(border),
       borderS = .circular(borderS),
       borderL = .circular(borderL),
       borderXL = .circular(borderXL),
       roundBorder = RoundedRectangleBorder(borderRadius: .circular(border)),
       roundBorderL = RoundedRectangleBorder(borderRadius: .circular(borderL)),
       roundBorderXL = RoundedRectangleBorder(
         borderRadius: .circular(borderXL),
       ),

       containerPadding = .all(padding),
       containerPaddingL = .all(paddingL),
       containerPaddingXL = .all(paddingXL),
       chatListItemPadding = .symmetric(horizontal: chatPadding),
       chatMessageEntryPadding = _sameLRB(chatPadding),
       buttonPadding = .all(paddingXL),
       iconPadding = .all(paddingS),
       textFieldPadding = .symmetric(horizontal: 6, vertical: 8),
       topBarPadding = .symmetric(horizontal: paddingXL),
       entryPadding = .symmetric(horizontal: paddingXL, vertical: paddingS),
       spacingPadding = .all(spacing / 2),
       spacingSPadding = .all(spacingS / 2);

  final LayoutType layoutType;
  final bool usesTouchInput;

  final BorderRadius borderS;
  final BorderRadius border;
  final BorderRadius borderL;
  final BorderRadius borderXL;

  final RoundedRectangleBorder roundBorder;
  final RoundedRectangleBorder roundBorderL;
  final RoundedRectangleBorder roundBorderXL;

  final double rightPaneWidth;

  final double chatPadding;
  final EdgeInsets chatListItemPadding;
  final EdgeInsets chatMessageEntryPadding;
  final EdgeInsets containerPadding;
  final EdgeInsets containerPaddingL;
  final EdgeInsets containerPaddingXL;
  final EdgeInsets textFieldPadding;
  final EdgeInsets buttonPadding;
  final EdgeInsets iconPadding;
  final EdgeInsets topBarPadding;
  final EdgeInsets entryPadding;

  /// Width of brand artwork used by centered, framed pages.
  final double framedPageLogoWidth;

  /// Maximum width for a centered page at the configured layout.
  final double framedPageMaxWidth;

  /// Outer horizontal inset for framed pages at the configured layout.
  final double framedPageHorizontalPadding;

  /// Outer vertical inset, adjusted for the primary input method.
  final double framedPageVerticalPadding;

  /// Padding inside a prominent page panel.
  final double framedPagePanelPadding;

  /// Corner radius of a prominent page panel.
  final double framedPagePanelRadius;

  /// Gap between a prominent brand mark and the panel content.
  final double framedPageLogoGap;

  /// Gap between major sections within a framed page panel.
  final double framedPageSectionGap;

  /// Gap before a brand mark rendered outside a framed page panel.
  final double framedPageOutsideLogoGap;

  final double topBarHeight;
  final double spacingS;
  final double spacing;

  final EdgeInsets spacingSPadding;
  final EdgeInsets spacingPadding;

  final double iconSizeXL;
  final double iconSizeL;

  static EdgeInsets _sameLRB(double x) => .fromLTRB(x, 0, x, x);

  final Duration fadeInDuration;
}

extension EdgeInsetsX on EdgeInsets {
  EdgeInsets only({
    bool left = false,
    bool right = false,
    bool top = false,
    bool bottom = false,
  }) => EdgeInsets.only(
    left: left ? this.left : 0.0,
    right: right ? this.right : 0.0,
    top: top ? this.top : 0.0,
    bottom: bottom ? this.bottom : 0.0,
  );

  EdgeInsets except({
    bool left = false,
    bool right = false,
    bool top = false,
    bool bottom = false,
  }) => EdgeInsets.only(
    left: left ? 0.0 : this.left,
    right: right ? 0.0 : this.right,
    top: top ? 0.0 : this.top,
    bottom: bottom ? 0.0 : this.bottom,
  );
}
