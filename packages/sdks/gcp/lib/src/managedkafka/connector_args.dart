// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_task_restart_policy.dart';

/// {@template pulumi_managedkafka_connector_connector_args_doc}
/// The set of arguments for Connector.
/// {@endtemplate}
/// {@macro pulumi_managedkafka_connector_connector_args_doc}
class const ConnectorArgs({
  /// Connector config as keys/values. The keys of the map are connector property names, for example: `connector.class`, `tasks.max`, `key.converter`.
  final pulumi.Input<Map<String, String>?>? configs,

  /// The connect cluster name.
  required final pulumi.Input<String> connectCluster,

  /// The ID to use for the connector, which will become the final component of the connector's name. This value is structured like: `my-connector-id`.
  required final pulumi.Input<String> connectorId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// ID of the location of the Kafka Connect resource. See https://cloud.google.com/managed-kafka/docs/locations for a list of supported locations.
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// A policy that specifies how to restart the failed connectors/tasks in a Cluster resource. If not set, the failed connectors/tasks won't be restarted.
  /// Structure is documented below.
  final pulumi.Input<ConnectorTaskRestartPolicy?>? taskRestartPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs': ?configs,
      'connectCluster': connectCluster,
      'connectorId': connectorId,
      'deletionPolicy': ?deletionPolicy,
      'location': location,
      'project': ?project,
      'taskRestartPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorTaskRestartPolicy,
            Map<String, dynamic>
          >(taskRestartPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeOptionalInput(
        map['configs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      connectCluster: pulumi.decodeInput(
        map['connectCluster'],
        pulumi.decodeString,
      ),
      connectorId: pulumi.decodeInput(map['connectorId'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      taskRestartPolicy: pulumi.decodeOptionalObjectInput(
        map['taskRestartPolicy'],
        ConnectorTaskRestartPolicy.fromMap,
      ),
    );
  }
}
