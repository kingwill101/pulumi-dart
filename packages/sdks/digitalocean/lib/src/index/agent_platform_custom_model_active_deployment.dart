// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_custom_model_active_deployment_endpoint.dart';

class const AgentPlatformCustomModelActiveDeployment({
  /// Timestamp when the deployment was created.
  final pulumi.Input<String?>? createdAt,

  /// Endpoint URLs exposed by the deployment.
  final pulumi.Input<List<AgentPlatformCustomModelActiveDeploymentEndpoint>?>?
  endpoints,

  /// ID of the dedicated inference deployment.
  final pulumi.Input<String?>? id,

  /// Name of the dedicated inference deployment.
  final pulumi.Input<String?>? name,

  /// Region slug of the dedicated inference deployment.
  final pulumi.Input<String?>? regionSlug,

  /// Current state of the deployment.
  final pulumi.Input<String?>? state,

  /// Timestamp when the deployment was last updated.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformCustomModelActiveDeploymentEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformCustomModelActiveDeploymentEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'name': ?name,
      'regionSlug': ?regionSlug,
      'state': ?state,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformCustomModelActiveDeploymentEndpoint.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      regionSlug: pulumi.decodeOptionalInput(
        map['regionSlug'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
