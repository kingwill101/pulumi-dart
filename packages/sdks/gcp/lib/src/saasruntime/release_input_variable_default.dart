// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReleaseInputVariableDefault({
  /// Name of a supported variable type. Supported types are STRING, INT, BOOL.
  /// Possible values are: `TYPE_UNSPECIFIED`, `STRING`, `INT`, `BOOL`.
  final pulumi.Input<String?>? type,

  /// String encoded value for the variable.
  final pulumi.Input<String?>? value,

  /// Name of the variable from actuation configs.
  required final pulumi.Input<String> variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?type,
      'value': ?value,
      'variable': variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
      variable: pulumi.decodeInput(map['variable'], pulumi.decodeString),
    );
  }
}
