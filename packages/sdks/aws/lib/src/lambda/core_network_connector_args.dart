// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'core_network_connector_configuration.dart';
import 'core_network_connector_timeouts.dart';

/// {@template pulumi_lambda_core_network_connector_core_network_connector_args_doc}
/// The set of arguments for CoreNetworkConnector.
/// {@endtemplate}
/// {@macro pulumi_lambda_core_network_connector_core_network_connector_args_doc}
class const CoreNetworkConnectorArgs({
  /// Network configuration of the connector. See `configuration` Block below.
  required final pulumi.Input<CoreNetworkConnectorConfiguration> configuration,

  /// Name of the network connector, unique within the account and Region. Changing this forces a new resource.
  final pulumi.Input<String?>? name,

  /// ARN of the IAM role that the network connector service assumes to manage elastic network interfaces in your VPC.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> operatorRole,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<CoreNetworkConnectorTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          pulumi.Input.mapInputValue<
            CoreNetworkConnectorConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'name': ?name,
      'operatorRole': operatorRole,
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
      configuration: pulumi.decodeObjectInput(
        map['configuration'],
        CoreNetworkConnectorConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operatorRole: pulumi.decodeInput(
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
