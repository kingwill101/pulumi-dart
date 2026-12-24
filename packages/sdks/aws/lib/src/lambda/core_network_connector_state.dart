// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'core_network_connector_configuration.dart';
import 'core_network_connector_timeouts.dart';

/// Input properties used for looking up and filtering CoreNetworkConnector resources.
class const CoreNetworkConnectorState({
  /// ARN of the network connector.
  final pulumi.Input<String?>? arn,

  /// Network configuration of the connector. See `configuration` Block below.
  final pulumi.Input<CoreNetworkConnectorConfiguration?>? configuration,

  /// Number of the connector's latest version. Each configuration change creates a new immutable version.
  final pulumi.Input<int?>? latestVersion,

  /// Version-qualified ARN of the connector's latest version. Use it for `service_config.egress_network_connector_arn` on an `aws.lambdaweb.FunctionRevision` resource.
  final pulumi.Input<String?>? latestVersionArn,

  /// Name of the network connector, unique within the account and Region. Changing this forces a new resource.
  final pulumi.Input<String?>? name,

  /// ARN of the IAM role that the network connector service assumes to manage elastic network interfaces in your VPC.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? operatorRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<CoreNetworkConnectorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            CoreNetworkConnectorConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'latestVersion': ?latestVersion,
      'latestVersionArn': ?latestVersionArn,
      'name': ?name,
      'operatorRole': ?operatorRole,
      'region': ?region,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CoreNetworkConnectorTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        CoreNetworkConnectorConfiguration.fromMap,
      ),
      latestVersion: pulumi.decodeOptionalInput(
        map['latestVersion'],
        pulumi.decodeInt,
      ),
      latestVersionArn: pulumi.decodeOptionalInput(
        map['latestVersionArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operatorRole: pulumi.decodeOptionalInput(
        map['operatorRole'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CoreNetworkConnectorTimeouts.fromMap,
      ),
    );
  }
}
