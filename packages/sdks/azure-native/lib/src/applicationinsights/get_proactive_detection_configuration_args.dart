// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_applicationinsights_get_proactive_detection_configuration_args_doc}
/// Arguments for getProactiveDetectionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_applicationinsights_get_proactive_detection_configuration_args_doc}
class const GetProactiveDetectionConfigurationArgs({
  /// The ProactiveDetection configuration ID. This is unique within a Application Insights component.
  required final pulumi.Input<String> configurationId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Application Insights component resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationId': configurationId,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationId: pulumi.decodeInput(
        map['configurationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
