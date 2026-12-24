// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of the configuration parameter type.
class const DscConfigurationParameterResponse({
  /// Gets or sets the default value of parameter.
  final pulumi.Input<String?>? defaultValue,

  /// Gets or sets a Boolean value to indicate whether the parameter is mandatory or not.
  final pulumi.Input<bool?>? isMandatory,

  /// Get or sets the position of the parameter.
  final pulumi.Input<int?>? position,

  /// Gets or sets the type of the parameter.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'isMandatory': ?isMandatory,
      'position': ?position,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      isMandatory: pulumi.decodeOptionalInput(
        map['isMandatory'],
        pulumi.decodeBool,
      ),
      position: pulumi.decodeOptionalInput(map['position'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
