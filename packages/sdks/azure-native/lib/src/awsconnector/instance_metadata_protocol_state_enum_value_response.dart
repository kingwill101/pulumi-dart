// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceMetadataProtocolStateEnumValue
class InstanceMetadataProtocolStateEnumValueResponse {
  /// Property value
  final pulumi.Input<String?>? value;

  /// Creates a new [InstanceMetadataProtocolStateEnumValueResponse].
  /// [value] Property value
  new({pulumi.Input<String?>? value})
    : value = value ?? pulumi.Input.fromValue('disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
