// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetThemeConfigurationUiColorPalette({
  /// Color (hexadecimal) that applies to selected states and buttons.
  required final pulumi.Input<String> accent,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the accent color.
  required final pulumi.Input<String> accentForeground,

  /// Color (hexadecimal) that applies to error messages.
  required final pulumi.Input<String> danger,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the error color.
  required final pulumi.Input<String> dangerForeground,

  /// Color (hexadecimal) that applies to the names of fields that are identified as dimensions.
  required final pulumi.Input<String> dimension,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the dimension color.
  required final pulumi.Input<String> dimensionForeground,

  /// Color (hexadecimal) that applies to the names of fields that are identified as measures.
  required final pulumi.Input<String> measure,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the measure color.
  required final pulumi.Input<String> measureForeground,

  /// Color (hexadecimal) that applies to visuals and other high emphasis UI.
  required final pulumi.Input<String> primaryBackground,

  /// Color (hexadecimal) of text and other foreground elements that appear over the primary background regions, such as grid lines, borders, table banding, icons, and so on.
  required final pulumi.Input<String> primaryForeground,

  /// Color (hexadecimal) that applies to the sheet background and sheet controls.
  required final pulumi.Input<String> secondaryBackground,

  /// Color (hexadecimal) that applies to any sheet title, sheet control text, or UI that appears over the secondary background.
  required final pulumi.Input<String> secondaryForeground,

  /// Color (hexadecimal) that applies to success messages, for example the check mark for a successful download.
  required final pulumi.Input<String> success,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the success color.
  required final pulumi.Input<String> successForeground,

  /// Color (hexadecimal) that applies to warning and informational messages.
  required final pulumi.Input<String> warning,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the warning color.
  required final pulumi.Input<String> warningForeground,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accent': accent,
      'accentForeground': accentForeground,
      'danger': danger,
      'dangerForeground': dangerForeground,
      'dimension': dimension,
      'dimensionForeground': dimensionForeground,
      'measure': measure,
      'measureForeground': measureForeground,
      'primaryBackground': primaryBackground,
      'primaryForeground': primaryForeground,
      'secondaryBackground': secondaryBackground,
      'secondaryForeground': secondaryForeground,
      'success': success,
      'successForeground': successForeground,
      'warning': warning,
      'warningForeground': warningForeground,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accent: pulumi.decodeInput(map['accent'], pulumi.decodeString),
      accentForeground: pulumi.decodeInput(
        map['accentForeground'],
        pulumi.decodeString,
      ),
      danger: pulumi.decodeInput(map['danger'], pulumi.decodeString),
      dangerForeground: pulumi.decodeInput(
        map['dangerForeground'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeInput(map['dimension'], pulumi.decodeString),
      dimensionForeground: pulumi.decodeInput(
        map['dimensionForeground'],
        pulumi.decodeString,
      ),
      measure: pulumi.decodeInput(map['measure'], pulumi.decodeString),
      measureForeground: pulumi.decodeInput(
        map['measureForeground'],
        pulumi.decodeString,
      ),
      primaryBackground: pulumi.decodeInput(
        map['primaryBackground'],
        pulumi.decodeString,
      ),
      primaryForeground: pulumi.decodeInput(
        map['primaryForeground'],
        pulumi.decodeString,
      ),
      secondaryBackground: pulumi.decodeInput(
        map['secondaryBackground'],
        pulumi.decodeString,
      ),
      secondaryForeground: pulumi.decodeInput(
        map['secondaryForeground'],
        pulumi.decodeString,
      ),
      success: pulumi.decodeInput(map['success'], pulumi.decodeString),
      successForeground: pulumi.decodeInput(
        map['successForeground'],
        pulumi.decodeString,
      ),
      warning: pulumi.decodeInput(map['warning'], pulumi.decodeString),
      warningForeground: pulumi.decodeInput(
        map['warningForeground'],
        pulumi.decodeString,
      ),
    );
  }
}
