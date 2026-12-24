// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DynamicSchema Properties
class const DynamicSchemaPropertiesResponse({
  /// Type of configuration model
  required final pulumi.Input<String> configurationModel,

  /// Type of configuration
  required final pulumi.Input<String> configurationType,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationModel': configurationModel,
      'configurationType': configurationType,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationModel: pulumi.decodeInput(
        map['configurationModel'],
        pulumi.decodeString,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
