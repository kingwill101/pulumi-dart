// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic Configuration Properties
class const DynamicConfigurationVersionPropertiesResponse({
  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Schema Id for configuration
  required final pulumi.Input<String> schemaId,

  /// Values of configuration version
  required final pulumi.Input<String> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'schemaId': schemaId,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeInput(map['schemaId'], pulumi.decodeString),
      values: pulumi.decodeInput(map['values'], pulumi.decodeString),
    );
  }
}
