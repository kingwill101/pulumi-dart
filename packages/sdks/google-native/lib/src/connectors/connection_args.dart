// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_config.dart';
import 'config_variable.dart';
import 'connection_eventing_enablement_type.dart';
import 'connectors_log_config.dart';
import 'destination_config.dart';
import 'eventing_config.dart';
import 'lock_config.dart';
import 'node_config.dart';
import 'ssl_config.dart';

/// {@template pulumi_connectors_v1_connection_args_doc}
/// The set of arguments for Connection.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_connection_args_doc}
class const ConnectionArgs({
  /// Optional. Configuration for establishing the connection's authentication with an external system.
  final pulumi.Input<AuthConfig?>? authConfig,

  /// Optional. Configuration for configuring the connection with an external system.
  final pulumi.Input<List<ConfigVariable>?>? configVariables,

  /// Required. Identifier to assign to the Connection. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> connectionId,

  /// Connector version on which the connection is created. The format is: projects/*/locations/*/providers/*/connectors/*/versions/* Only global location is supported for ConnectorVersion resource.
  required final pulumi.Input<String> connectorVersion,

  /// Optional. Description of the resource.
  final pulumi.Input<String?>? description,

  /// Optional. Configuration of the Connector's destination. Only accepted for Connectors that accepts user defined destination(s).
  final pulumi.Input<List<DestinationConfig>?>? destinationConfigs,

  /// Optional. Eventing config of a connection
  final pulumi.Input<EventingConfig?>? eventingConfig,

  /// Optional. Eventing enablement type. Will be nil if eventing is not enabled.
  final pulumi.Input<ConnectionEventingEnablementType?>? eventingEnablementType,

  /// Optional. Resource labels to represent user-provided metadata. Refer to cloud documentation on labels for more details. https://cloud.google.com/compute/docs/labeling-resources
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Optional. Configuration that indicates whether or not the Connection can be edited.
  final pulumi.Input<LockConfig?>? lockConfig,

  /// Optional. Log configuration for the connection.
  final pulumi.Input<ConnectorsLogConfig?>? logConfig,

  /// Optional. Node configuration for the connection.
  final pulumi.Input<NodeConfig?>? nodeConfig,
  final pulumi.Input<String?>? project,

  /// Optional. Service account needed for runtime plane to access Google Cloud resources.
  final pulumi.Input<String?>? serviceAccount,

  /// Optional. Ssl config of a connection
  final pulumi.Input<SslConfig?>? sslConfig,

  /// Optional. Suspended indicates if a user has suspended a connection or not.
  final pulumi.Input<bool?>? suspended,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfig':
          ?pulumi.Input.mapOptionalInputValue<AuthConfig, Map<String, dynamic>>(
            authConfig,
            (value) => value.toMap(),
          ),
      'configVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConfigVariable>,
            List<Map<String, dynamic>>
          >(
            configVariables,
            (value) =>
                pulumi.Input.encodeList<ConfigVariable, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'connectionId': connectionId,
      'connectorVersion': connectorVersion,
      'description': ?description,
      'destinationConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DestinationConfig>,
            List<Map<String, dynamic>>
          >(
            destinationConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  DestinationConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'eventingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EventingConfig,
            Map<String, dynamic>
          >(eventingConfig, (value) => value.toMap()),
      'eventingEnablementType':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionEventingEnablementType,
            String
          >(eventingEnablementType, (value) => value.wireValue),
      'labels': ?labels,
      'location': ?location,
      'lockConfig':
          ?pulumi.Input.mapOptionalInputValue<LockConfig, Map<String, dynamic>>(
            lockConfig,
            (value) => value.toMap(),
          ),
      'logConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorsLogConfig,
            Map<String, dynamic>
          >(logConfig, (value) => value.toMap()),
      'nodeConfig':
          ?pulumi.Input.mapOptionalInputValue<NodeConfig, Map<String, dynamic>>(
            nodeConfig,
            (value) => value.toMap(),
          ),
      'project': ?project,
      'serviceAccount': ?serviceAccount,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<SslConfig, Map<String, dynamic>>(
            sslConfig,
            (value) => value.toMap(),
          ),
      'suspended': ?suspended,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfig: pulumi.decodeOptionalObjectInput(
        map['authConfig'],
        AuthConfig.fromMap,
      ),
      configVariables: pulumi.decodeOptionalInput(
        map['configVariables'],
        (value) => pulumi.decodeObjectList(value, ConfigVariable.fromMap),
      ),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectorVersion: pulumi.decodeInput(
        map['connectorVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationConfigs: pulumi.decodeOptionalInput(
        map['destinationConfigs'],
        (value) => pulumi.decodeObjectList(value, DestinationConfig.fromMap),
      ),
      eventingConfig: pulumi.decodeOptionalObjectInput(
        map['eventingConfig'],
        EventingConfig.fromMap,
      ),
      eventingEnablementType: pulumi.decodeEnumOptionalInput(
        map['eventingEnablementType'],
        ConnectionEventingEnablementType.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockConfig: pulumi.decodeOptionalObjectInput(
        map['lockConfig'],
        LockConfig.fromMap,
      ),
      logConfig: pulumi.decodeOptionalObjectInput(
        map['logConfig'],
        ConnectorsLogConfig.fromMap,
      ),
      nodeConfig: pulumi.decodeOptionalObjectInput(
        map['nodeConfig'],
        NodeConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      sslConfig: pulumi.decodeOptionalObjectInput(
        map['sslConfig'],
        SslConfig.fromMap,
      ),
      suspended: pulumi.decodeOptionalInput(
        map['suspended'],
        pulumi.decodeBool,
      ),
    );
  }
}
