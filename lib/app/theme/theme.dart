import 'package:flutter/material.dart';

/// Squared theme, built on the "Subtle Gradient Design System":
/// white canvas, one indigo accent (with a soft violet → blue gradient),
/// system font in weights 400/500 only, normal letter spacing, no shadows,
/// separation by spacing and surfaces instead of borders, 0.33 s transitions.
///
/// Usage:
///   MaterialApp(theme: AppTheme.light(), darkTheme: AppTheme.dark())
///   context.palette.owed  // app-specific colors via the ThemeExtension

// ─────────────────────────────────────────────────────────────────────────────
// Colors
// ─────────────────────────────────────────────────────────────────────────────

abstract final class AppColors {
  // Primary — the only chromatic color, reserved for primary actions.
  static const primary = Color(0xFF6C63D9); // Gradient Indigo
  static const primaryEnd = Color(0xFF4F8FE8); // gradient end (violet → blue)
  static const primaryPressed = Color(0xFF5A51C4); // subtle darkening on press

  // Surfaces
  static const white = Color(0xFFFFFFFF); // canvas
  static const softLavender = Color(0xFFF5F4FA); // alternate surface
  static const translucentWhite = Color(0xD1FFFFFF); // 82% white, frosted bars
  static const overlay = Color(0xA6808080); // 65% gray, modal scrim

  // Text & neutrals
  static const ink = Color(0xFF202033); // headings, primary text, dark surface
  static const slate = Color(0xFF454558); // body text
  static const mutedSlate = Color(0xFF707084); // tertiary text, text links
  static const mistGray = Color(0xFF9292A5); // placeholders, disabled
  static const cloudGray = Color(0xFFEEEEEE); // light dividers
  static const paleSilver = Color(0xFFD0D1D2); // subtle UI delineation
  static const subtleShadow = Color(0x0D000000); // 5% black, rare hover hint

  // Dark mode surfaces (derived from Ink)
  static const inkRaised = Color(0xFF2A2A40);
  static const inkDivider = Color(0xFF33334A);
  static const inkBodyText = Color(0xFFD6D6E0);

  // Money states — app-specific (the design system has no semantic colors),
  // kept muted so they never compete with the primary indigo.
  static const owed = Color(0xFF1F9D63);
  static const owe = Color(0xFFD64545);
  static const owedOnDark = Color(0xFF3CC683);
  static const oweOnDark = Color(0xFFF06A6A);
  static const error = owe;
}

// ─────────────────────────────────────────────────────────────────────────────
// Gradients — used sparingly: primary CTAs and quiet atmospheric washes.
// ─────────────────────────────────────────────────────────────────────────────

abstract final class AppGradients {
  /// Primary call to action (e.g. "Save expense", "Settle up").
  static const primary = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.primary, AppColors.primaryEnd],
  );

  /// Barely perceptible wash for headers and hero areas (≈10% tints).
  static const atmosphere = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFF0EFFB), Color(0xFFEDF4FD), AppColors.white],
  );

  static const atmosphereDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF29274A), Color(0xFF222D47), AppColors.ink],
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Spacing, radius, motion
// ─────────────────────────────────────────────────────────────────────────────

/// 8 px base unit.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

/// Sharp by default, 4 px for interactive elements, 12 px for large surfaces.
abstract final class AppRadius {
  static const double none = 0;
  static const double button = 4;
  static const double card = 12;

  static const buttonRadius = BorderRadius.all(Radius.circular(button));
  static const cardRadius = BorderRadius.all(Radius.circular(card));
}

/// One timing for every state change: color and background, never scale.
abstract final class AppMotion {
  static const duration = Duration(milliseconds: 330);
  static const fast = Duration(milliseconds: 250);
  static const curve = Cubic(0.5, 0, 0, 0.75);
}

/// Ready-made decorations for widgets the theme can't style directly.
abstract final class AppDecorations {
  static const primaryGradientButton = BoxDecoration(
    gradient: AppGradients.primary,
    borderRadius: AppRadius.buttonRadius,
  );

  static const atmosphereBackground = BoxDecoration(
    gradient: AppGradients.atmosphere,
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// Typography — system font (SF on iOS, Roboto on Android), weights 400/500,
// normal letter spacing, no uppercase.
// ─────────────────────────────────────────────────────────────────────────────

abstract final class AppTypography {
  static TextTheme textTheme({
    required Color primary,
    required Color body,
    required Color muted,
  }) {
    TextStyle style(
      double size,
      FontWeight weight,
      double height,
      Color color,
    ) => TextStyle(
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: 0,
      color: color,
    );

    const regular = FontWeight.w400;
    const medium = FontWeight.w500;

    return TextTheme(
      displayLarge: style(40, medium, 1.20, primary), // hero title
      displayMedium: style(
        28,
        medium,
        1.20,
        primary,
      ), // hero on mobile, big totals
      displaySmall: style(24, medium, 1.25, primary),
      headlineMedium: style(22, regular, 1.27, primary), // promo / highlight
      headlineSmall: style(20, medium, 1.25, primary),
      titleLarge: style(17, medium, 1.18, primary), // screen & section titles
      titleMedium: style(17, medium, 1.18, primary), // item names
      titleSmall: style(14, medium, 1.20, primary), // list titles, nav items
      bodyLarge: style(14, regular, 1.43, primary), // inputs
      bodyMedium: style(14, regular, 1.43, body), // body text
      bodySmall: style(12, regular, 1.33, muted), // captions, metadata
      labelLarge: style(14, medium, 1.20, primary), // buttons
      labelMedium: style(12, medium, 1.20, muted), // bottom nav, chips
      labelSmall: style(11, medium, 1.20, muted),
    );
  }

  /// Money amounts: tabular figures so digits line up in lists.
  static TextStyle amount(TextStyle base) =>
      base.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}

// ─────────────────────────────────────────────────────────────────────────────
// Theme extension — app-specific tokens reachable via `context.palette`.
// ─────────────────────────────────────────────────────────────────────────────

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.owed,
    required this.owe,
    required this.mutedText,
    required this.placeholder,
    required this.surfaceAlt,
    required this.divider,
    required this.frostedBar,
    required this.primaryGradient,
    required this.atmosphereGradient,
  });

  final Color owed;
  final Color owe;
  final Color mutedText;
  final Color placeholder;
  final Color surfaceAlt;
  final Color divider;
  final Color frostedBar;
  final Gradient primaryGradient;
  final Gradient atmosphereGradient;

  static const light = AppPalette(
    owed: AppColors.owed,
    owe: AppColors.owe,
    mutedText: AppColors.mutedSlate,
    placeholder: AppColors.mistGray,
    surfaceAlt: AppColors.softLavender,
    divider: AppColors.cloudGray,
    frostedBar: AppColors.translucentWhite,
    primaryGradient: AppGradients.primary,
    atmosphereGradient: AppGradients.atmosphere,
  );

  static const dark = AppPalette(
    owed: AppColors.owedOnDark,
    owe: AppColors.oweOnDark,
    mutedText: AppColors.mistGray,
    placeholder: AppColors.mutedSlate,
    surfaceAlt: AppColors.inkRaised,
    divider: AppColors.inkDivider,
    frostedBar: Color(0xD1202033),
    primaryGradient: AppGradients.primary,
    atmosphereGradient: AppGradients.atmosphereDark,
  );

  @override
  AppPalette copyWith({
    Color? owed,
    Color? owe,
    Color? mutedText,
    Color? placeholder,
    Color? surfaceAlt,
    Color? divider,
    Color? frostedBar,
    Gradient? primaryGradient,
    Gradient? atmosphereGradient,
  }) {
    return AppPalette(
      owed: owed ?? this.owed,
      owe: owe ?? this.owe,
      mutedText: mutedText ?? this.mutedText,
      placeholder: placeholder ?? this.placeholder,
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      divider: divider ?? this.divider,
      frostedBar: frostedBar ?? this.frostedBar,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      atmosphereGradient: atmosphereGradient ?? this.atmosphereGradient,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      owed: Color.lerp(owed, other.owed, t)!,
      owe: Color.lerp(owe, other.owe, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      placeholder: Color.lerp(placeholder, other.placeholder, t)!,
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      frostedBar: Color.lerp(frostedBar, other.frostedBar, t)!,
      primaryGradient: Gradient.lerp(
        primaryGradient,
        other.primaryGradient,
        t,
      )!,
      atmosphereGradient: Gradient.lerp(
        atmosphereGradient,
        other.atmosphereGradient,
        t,
      )!,
    );
  }
}

extension AppThemeContext on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

// ─────────────────────────────────────────────────────────────────────────────
// ThemeData
// ─────────────────────────────────────────────────────────────────────────────

abstract final class AppTheme {
  static ThemeData light() => _build(
    brightness: Brightness.light,
    palette: AppPalette.light,
    background: AppColors.white,
    surfaceAlt: AppColors.softLavender,
    primaryText: AppColors.ink,
    bodyText: AppColors.slate,
    mutedText: AppColors.mutedSlate,
    divider: AppColors.cloudGray,
    outline: AppColors.paleSilver,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    palette: AppPalette.dark,
    background: AppColors.ink,
    surfaceAlt: AppColors.inkRaised,
    primaryText: AppColors.white,
    bodyText: AppColors.inkBodyText,
    mutedText: AppColors.mistGray,
    divider: AppColors.inkDivider,
    outline: AppColors.inkDivider,
  );

  static ThemeData _build({
    required Brightness brightness,
    required AppPalette palette,
    required Color background,
    required Color surfaceAlt,
    required Color primaryText,
    required Color bodyText,
    required Color mutedText,
    required Color divider,
    required Color outline,
  }) {
    final textTheme = AppTypography.textTheme(
      primary: primaryText,
      body: bodyText,
      muted: mutedText,
    );

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      primaryContainer: surfaceAlt,
      onPrimaryContainer: primaryText,
      secondary: AppColors.primaryEnd,
      onSecondary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      surface: background,
      onSurface: primaryText,
      onSurfaceVariant: mutedText,
      surfaceContainerLowest: background,
      surfaceContainerLow: surfaceAlt,
      surfaceContainer: surfaceAlt,
      surfaceContainerHigh: surfaceAlt,
      surfaceContainerHighest: surfaceAlt,
      outline: outline,
      outlineVariant: divider,
      shadow: AppColors.subtleShadow,
      scrim: AppColors.overlay,
      surfaceTint: Colors.transparent,
    );

    const buttonShape = WidgetStatePropertyAll<OutlinedBorder>(
      RoundedRectangleBorder(borderRadius: AppRadius.buttonRadius),
    );
    const noElevation = WidgetStatePropertyAll<double>(0);
    const noOverlay = WidgetStatePropertyAll<Color>(Colors.transparent);
    const buttonSize = WidgetStatePropertyAll<Size>(Size(64, 48));
    const buttonPadding = WidgetStatePropertyAll<EdgeInsetsGeometry>(
      EdgeInsets.symmetric(horizontal: AppSpacing.md),
    );

    // Primary: solid indigo (use AppDecorations.primaryGradientButton for the
    // gradient variant). Darkens slightly on press — no ripple, no scale.
    final primaryButton = ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) return surfaceAlt;
        if (states.contains(WidgetState.pressed) ||
            states.contains(WidgetState.hovered)) {
          return AppColors.primaryPressed;
        }
        return AppColors.primary;
      }),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? AppColors.mistGray
            : AppColors.white,
      ),
      overlayColor: noOverlay,
      elevation: noElevation,
      shadowColor: noOverlay,
      minimumSize: buttonSize,
      padding: buttonPadding,
      shape: buttonShape,
      textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
      animationDuration: AppMotion.duration,
      splashFactory: NoSplash.splashFactory,
    );

    // Secondary: quiet surface fill, slate text, no border.
    final secondaryButton = ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.pressed) ? divider : surfaceAlt,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.disabled)
            ? AppColors.mistGray
            : bodyText,
      ),
      side: const WidgetStatePropertyAll(BorderSide.none),
      overlayColor: noOverlay,
      elevation: noElevation,
      minimumSize: buttonSize,
      padding: buttonPadding,
      shape: buttonShape,
      textStyle: WidgetStatePropertyAll(textTheme.labelLarge),
      animationDuration: AppMotion.duration,
      splashFactory: NoSplash.splashFactory,
    );

    // Text link: muted, regular weight, darkens on press.
    final textLinkButton = ButtonStyle(
      foregroundColor: WidgetStateProperty.resolveWith(
        (states) =>
            states.contains(WidgetState.pressed) ? primaryText : mutedText,
      ),
      overlayColor: noOverlay,
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      ),
      shape: buttonShape,
      textStyle: WidgetStatePropertyAll(textTheme.bodyMedium),
      animationDuration: AppMotion.duration,
      splashFactory: NoSplash.splashFactory,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      splashFactory: NoSplash.splashFactory,
      extensions: [palette],
      dividerTheme: DividerThemeData(color: divider, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: primaryText,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: primaryText),
      ),
      filledButtonTheme: FilledButtonThemeData(style: primaryButton),
      elevatedButtonTheme: ElevatedButtonThemeData(style: primaryButton),
      outlinedButtonTheme: OutlinedButtonThemeData(style: secondaryButton),
      textButtonTheme: TextButtonThemeData(style: textLinkButton),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStatePropertyAll(primaryText),
          overlayColor: WidgetStatePropertyAll(surfaceAlt),
          shape: buttonShape,
          animationDuration: AppMotion.duration,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        shape: RoundedRectangleBorder(borderRadius: AppRadius.cardRadius),
      ),
      cardTheme: CardThemeData(
        color: surfaceAlt,
        elevation: 0,
        margin: EdgeInsets.zero,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.cardRadius),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
        minVerticalPadding: 12,
        titleTextStyle: textTheme.titleSmall,
        subtitleTextStyle: textTheme.bodySmall,
        leadingAndTrailingTextStyle: textTheme.titleSmall,
        iconColor: bodyText,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: false,
        hintStyle: textTheme.bodyLarge?.copyWith(color: palette.placeholder),
        labelStyle: textTheme.bodyMedium?.copyWith(color: mutedText),
        floatingLabelStyle: textTheme.bodySmall?.copyWith(
          color: AppColors.primary,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: UnderlineInputBorder(borderSide: BorderSide(color: divider)),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: divider),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.error, width: 1.5),
        ),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionHandleColor: AppColors.primary,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: background,
        elevation: 0,
        height: 64,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        indicatorColor: surfaceAlt,
        indicatorShape: const RoundedRectangleBorder(
          borderRadius: AppRadius.buttonRadius,
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected)
                ? AppColors.primary
                : mutedText,
          ),
        ),
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            size: 24,
            color: states.contains(WidgetState.selected)
                ? AppColors.primary
                : mutedText,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceAlt,
        selectedColor: AppColors.primary,
        disabledColor: surfaceAlt,
        labelStyle: textTheme.labelLarge?.copyWith(color: bodyText),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: AppColors.white,
        ),
        side: BorderSide.none,
        showCheckmark: false,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xs,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.buttonRadius,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(AppColors.white),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary
              : outline,
        ),
        trackOutlineColor: noOverlay,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primary
              : Colors.transparent,
        ),
        side: BorderSide(color: outline, width: 1.5),
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.buttonRadius,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: surfaceAlt,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        modalElevation: 0,
        modalBarrierColor: AppColors.overlay,
        showDragHandle: true,
        dragHandleColor: outline,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.card),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.cardRadius),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.white,
        ),
        actionTextColor: AppColors.primaryEnd,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.buttonRadius,
        ),
      ),
    );
  }
}
