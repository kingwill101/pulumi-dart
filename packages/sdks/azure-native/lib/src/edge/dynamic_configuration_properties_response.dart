// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dynamic Configuration Properties
class const DynamicConfigurationPropertiesResponse({
  /// Current Version of dynamic configuration
  required final pulumi.Input<String> currentVersion,

  /// Type of dynamic configuration model
  required final pulumi.Input<String> dynamicConfigurationModel,

  /// Type of dynamic configuration
  required final pulumi.Input<String> dynamicConfigurationType,

  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersion': currentVersion,
      'dynamicConfigurationModel': dynamicConfigurationModel,
      'dynamicConfigurationType': dynamicConfigurationType,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersion: pulumi.decodeInput(
        map['currentVersion'],
        pulumi.decodeString,
      ),
      dynamicConfigurationModel: pulumi.decodeInput(
        map['dynamicConfigurationModel'],
        pulumi.decodeString,
      ),
      dynamicConfigurationType: pulumi.decodeInput(
        map['dynamicConfigurationType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
