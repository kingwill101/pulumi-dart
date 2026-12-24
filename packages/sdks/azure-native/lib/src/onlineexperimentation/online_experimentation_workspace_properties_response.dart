// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_encryption_configuration_response.dart';

/// The properties of an online experimentation workspace.
class const OnlineExperimentationWorkspacePropertiesResponse({
  /// The resource identifier of App Configuration with which this online experimentation workspace is tied for experimentation. This is a required field for creating an online experimentation workspace.
  required final pulumi.Input<String> appConfigurationResourceId,

  /// The encryption configuration for the online experimentation workspace resource.
  final pulumi.Input<ResourceEncryptionConfigurationResponse?>? encryption,

  /// The data plane endpoint for the online experimentation workspace resource.
  required final pulumi.Input<String> endpoint,

  /// The resource identifier of the Log Analytics workspace which online experimentation workspace uses for generating experiment analysis results.
  required final pulumi.Input<String> logAnalyticsWorkspaceResourceId,

  /// The resource identifier of storage account where logs are exported from Log Analytics workspace. online experimentation workspace uses it generating experiment analysis results.
  required final pulumi.Input<String> logsExporterStorageAccountResourceId,

  /// The provisioning state for the resource
  required final pulumi.Input<String> provisioningState,

  /// The Id of the workspace.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConfigurationResourceId': appConfigurationResourceId,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceEncryptionConfigurationResponse,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'endpoint': endpoint,
      'logAnalyticsWorkspaceResourceId': logAnalyticsWorkspaceResourceId,
      'logsExporterStorageAccountResourceId':
          logsExporterStorageAccountResourceId,
      'provisioningState': provisioningState,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConfigurationResourceId: pulumi.decodeInput(
        map['appConfigurationResourceId'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        ResourceEncryptionConfigurationResponse.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      logAnalyticsWorkspaceResourceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      logsExporterStorageAccountResourceId: pulumi.decodeInput(
        map['logsExporterStorageAccountResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
