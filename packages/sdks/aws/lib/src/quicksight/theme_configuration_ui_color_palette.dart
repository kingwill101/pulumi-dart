// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ThemeConfigurationUiColorPalette({
  /// Color (hexadecimal) that applies to selected states and buttons.
  final pulumi.Input<String?>? accent,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the accent color.
  final pulumi.Input<String?>? accentForeground,

  /// Color (hexadecimal) that applies to error messages.
  final pulumi.Input<String?>? danger,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the error color.
  final pulumi.Input<String?>? dangerForeground,

  /// Color (hexadecimal) that applies to the names of fields that are identified as dimensions.
  final pulumi.Input<String?>? dimension,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the dimension color.
  final pulumi.Input<String?>? dimensionForeground,

  /// Color (hexadecimal) that applies to the names of fields that are identified as measures.
  final pulumi.Input<String?>? measure,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the measure color.
  final pulumi.Input<String?>? measureForeground,

  /// Color (hexadecimal) that applies to visuals and other high emphasis UI.
  final pulumi.Input<String?>? primaryBackground,

  /// Color (hexadecimal) of text and other foreground elements that appear over the primary background regions, such as grid lines, borders, table banding, icons, and so on.
  final pulumi.Input<String?>? primaryForeground,

  /// Color (hexadecimal) that applies to the sheet background and sheet controls.
  final pulumi.Input<String?>? secondaryBackground,

  /// Color (hexadecimal) that applies to any sheet title, sheet control text, or UI that appears over the secondary background.
  final pulumi.Input<String?>? secondaryForeground,

  /// Color (hexadecimal) that applies to success messages, for example the check mark for a successful download.
  final pulumi.Input<String?>? success,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the success color.
  final pulumi.Input<String?>? successForeground,

  /// Color (hexadecimal) that applies to warning and informational messages.
  final pulumi.Input<String?>? warning,

  /// Color (hexadecimal) that applies to any text or other elements that appear over the warning color.
  final pulumi.Input<String?>? warningForeground,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accent': ?accent,
      'accentForeground': ?accentForeground,
      'danger': ?danger,
      'dangerForeground': ?dangerForeground,
      'dimension': ?dimension,
      'dimensionForeground': ?dimensionForeground,
      'measure': ?measure,
      'measureForeground': ?measureForeground,
      'primaryBackground': ?primaryBackground,
      'primaryForeground': ?primaryForeground,
      'secondaryBackground': ?secondaryBackground,
      'secondaryForeground': ?secondaryForeground,
      'success': ?success,
      'successForeground': ?successForeground,
      'warning': ?warning,
      'warningForeground': ?warningForeground,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accent: pulumi.decodeOptionalInput(map['accent'], pulumi.decodeString),
      accentForeground: pulumi.decodeOptionalInput(
        map['accentForeground'],
        pulumi.decodeString,
      ),
      danger: pulumi.decodeOptionalInput(map['danger'], pulumi.decodeString),
      dangerForeground: pulumi.decodeOptionalInput(
        map['dangerForeground'],
        pulumi.decodeString,
      ),
      dimension: pulumi.decodeOptionalInput(
        map['dimension'],
        pulumi.decodeString,
      ),
      dimensionForeground: pulumi.decodeOptionalInput(
        map['dimensionForeground'],
        pulumi.decodeString,
      ),
      measure: pulumi.decodeOptionalInput(map['measure'], pulumi.decodeString),
      measureForeground: pulumi.decodeOptionalInput(
        map['measureForeground'],
        pulumi.decodeString,
      ),
      primaryBackground: pulumi.decodeOptionalInput(
        map['primaryBackground'],
        pulumi.decodeString,
      ),
      primaryForeground: pulumi.decodeOptionalInput(
        map['primaryForeground'],
        pulumi.decodeString,
      ),
      secondaryBackground: pulumi.decodeOptionalInput(
        map['secondaryBackground'],
        pulumi.decodeString,
      ),
      secondaryForeground: pulumi.decodeOptionalInput(
        map['secondaryForeground'],
        pulumi.decodeString,
      ),
      success: pulumi.decodeOptionalInput(map['success'], pulumi.decodeString),
      successForeground: pulumi.decodeOptionalInput(
        map['successForeground'],
        pulumi.decodeString,
      ),
      warning: pulumi.decodeOptionalInput(map['warning'], pulumi.decodeString),
      warningForeground: pulumi.decodeOptionalInput(
        map['warningForeground'],
        pulumi.decodeString,
      ),
    );
  }
}
