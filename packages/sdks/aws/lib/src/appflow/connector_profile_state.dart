// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_profile_connector_profile_config.dart';

/// Input properties used for looking up and filtering ConnectorProfile resources.
class const ConnectorProfileState({
  /// ARN of the connector profile.
  final pulumi.Input<String?>? arn,

  /// Connection mode and specifies whether it is public or private. Private flows use AWS PrivateLink to route data over AWS infrastructure without exposing it to the public internet. One of: `Public`, `Private`.
  final pulumi.Input<String?>? connectionMode,

  /// Label of the connector. The label is unique for each `ConnectorRegistration` in your AWS account. Only needed if calling for the `CustomConnector` connector type.
  final pulumi.Input<String?>? connectorLabel,

  /// Connector-specific configuration and credentials. See `connectorProfileConfig` Block for details.
  final pulumi.Input<ConnectorProfileConnectorProfileConfig?>?
  connectorProfileConfig,

  /// Type of connector. One of: `Amplitude`, `CustomConnector`, `CustomerProfiles`, `Datadog`, `Dynatrace`, `EventBridge`, `Googleanalytics`, `Honeycode`, `Infornexus`, `LookoutMetrics`, `Marketo`, `Redshift`, `S3`, `Salesforce`, `SAPOData`, `Servicenow`, `Singular`, `Slack`, `Snowflake`, `Trendmicro`, `Upsolver`, `Veeva`, `Zendesk`.
  final pulumi.Input<String?>? connectorType,

  /// ARN of the connector profile credentials.
  final pulumi.Input<String?>? credentialsArn,

  /// ARN of the KMS key you provide for encryption. This is required if you do not want to use the Amazon AppFlow-managed KMS key. If you don't provide anything here, Amazon AppFlow uses the Amazon AppFlow-managed KMS key.
  final pulumi.Input<String?>? kmsArn,

  /// Name of the connector profile. The name is unique for each `ConnectorProfile` in your AWS account.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'connectionMode': ?connectionMode,
      'connectorLabel': ?connectorLabel,
      'connectorProfileConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorProfileConnectorProfileConfig,
            Map<String, dynamic>
          >(connectorProfileConfig, (value) => value.toMap()),
      'connectorType': ?connectorType,
      'credentialsArn': ?credentialsArn,
      'kmsArn': ?kmsArn,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      connectionMode: pulumi.decodeOptionalInput(
        map['connectionMode'],
        pulumi.decodeString,
      ),
      connectorLabel: pulumi.decodeOptionalInput(
        map['connectorLabel'],
        pulumi.decodeString,
      ),
      connectorProfileConfig: pulumi.decodeOptionalObjectInput(
        map['connectorProfileConfig'],
        ConnectorProfileConnectorProfileConfig.fromMap,
      ),
      connectorType: pulumi.decodeOptionalInput(
        map['connectorType'],
        pulumi.decodeString,
      ),
      credentialsArn: pulumi.decodeOptionalInput(
        map['credentialsArn'],
        pulumi.decodeString,
      ),
      kmsArn: pulumi.decodeOptionalInput(map['kmsArn'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
