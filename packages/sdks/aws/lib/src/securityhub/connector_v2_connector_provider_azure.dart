// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_v2_connector_provider_azure_scope_configuration.dart';

class const ConnectorV2ConnectorProviderAzure({
  /// ARN of the AWS Config multi-cloud connector used to establish the connection to Azure. See `aws.cfg.Connector`.
  required final pulumi.Input<String> awsConfigConnectorArn,

  /// Set of Azure regions to monitor.
  required final pulumi.Input<List<String>> azureRegions,

  /// Scope configuration that defines which Azure resources are monitored. See `scopeConfiguration` below.
  required final pulumi.Input<
    ConnectorV2ConnectorProviderAzureScopeConfiguration
  >
  scopeConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsConfigConnectorArn': awsConfigConnectorArn,
      'azureRegions': azureRegions,
      'scopeConfiguration':
          pulumi.Input.mapInputValue<
            ConnectorV2ConnectorProviderAzureScopeConfiguration,
            Map<String, dynamic>
          >(scopeConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsConfigConnectorArn: pulumi.decodeInput(
        map['awsConfigConnectorArn'],
        pulumi.decodeString,
      ),
      azureRegions: pulumi.decodeInput(
        map['azureRegions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scopeConfiguration: pulumi.decodeObjectInput(
        map['scopeConfiguration'],
        ConnectorV2ConnectorProviderAzureScopeConfiguration.fromMap,
      ),
    );
  }
}
