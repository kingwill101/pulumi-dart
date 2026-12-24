// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_resource_settings_response.dart';

/// Resource requirements for each container instance within an online deployment.
class const ContainerResourceRequirementsResponse({
  /// Container resource limit info:
  final pulumi.Input<ContainerResourceSettingsResponse?>?
  containerResourceLimits,

  /// Container resource request info:
  final pulumi.Input<ContainerResourceSettingsResponse?>?
  containerResourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerResourceLimits':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResourceSettingsResponse,
            Map<String, dynamic>
          >(containerResourceLimits, (value) => value.toMap()),
      'containerResourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerResourceSettingsResponse,
            Map<String, dynamic>
          >(containerResourceRequests, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerResourceLimits: pulumi.decodeOptionalObjectInput(
        map['containerResourceLimits'],
        ContainerResourceSettingsResponse.fromMap,
      ),
      containerResourceRequests: pulumi.decodeOptionalObjectInput(
        map['containerResourceRequests'],
        ContainerResourceSettingsResponse.fromMap,
      ),
    );
  }
}
