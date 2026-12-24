// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Settings for terminal appearance.
class const TerminalSettings({
  /// Size of terminal font.
  final pulumi.Input<dynamic>? fontSize,

  /// Style of terminal font.
  final pulumi.Input<dynamic>? fontStyle,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fontSize': ?fontSize, 'fontStyle': ?fontStyle};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fontSize: pulumi.decodeOptionalInput(map['fontSize'], (value) => value),
      fontStyle: pulumi.decodeOptionalInput(map['fontStyle'], (value) => value),
    );
  }
}
