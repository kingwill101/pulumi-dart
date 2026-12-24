// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SSIS property override.
class const SSISPropertyOverrideResponse({
  /// Whether SSIS package property override value is sensitive data. Value will be encrypted in SSISDB if it is true
  final pulumi.Input<bool?>? isSensitive,

  /// SSIS package property override value. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'isSensitive': ?isSensitive, 'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isSensitive: pulumi.decodeOptionalInput(
        map['isSensitive'],
        pulumi.decodeBool,
      ),
      value: pulumi.decodeInput(map['value'], (value) => value),
    );
  }
}
