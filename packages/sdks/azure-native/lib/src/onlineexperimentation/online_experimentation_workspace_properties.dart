// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_encryption_configuration.dart';

/// The properties of an online experimentation workspace.
class const OnlineExperimentationWorkspaceProperties({
  /// The resource identifier of App Configuration with which this online experimentation workspace is tied for experimentation. This is a required field for creating an online experimentation workspace.
  required final pulumi.Input<String> appConfigurationResourceId,

  /// The encryption configuration for the online experimentation workspace resource.
  final pulumi.Input<ResourceEncryptionConfiguration?>? encryption,

  /// The resource identifier of the Log Analytics workspace which online experimentation workspace uses for generating experiment analysis results.
  required final pulumi.Input<String> logAnalyticsWorkspaceResourceId,

  /// The resource identifier of storage account where logs are exported from Log Analytics workspace. online experimentation workspace uses it generating experiment analysis results.
  required final pulumi.Input<String> logsExporterStorageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConfigurationResourceId': appConfigurationResourceId,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceEncryptionConfiguration,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'logAnalyticsWorkspaceResourceId': logAnalyticsWorkspaceResourceId,
      'logsExporterStorageAccountResourceId':
          logsExporterStorageAccountResourceId,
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
        ResourceEncryptionConfiguration.fromMap,
      ),
      logAnalyticsWorkspaceResourceId: pulumi.decodeInput(
        map['logAnalyticsWorkspaceResourceId'],
        pulumi.decodeString,
      ),
      logsExporterStorageAccountResourceId: pulumi.decodeInput(
        map['logsExporterStorageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
