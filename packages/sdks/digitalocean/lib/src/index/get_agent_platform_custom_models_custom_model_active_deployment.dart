// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_custom_models_custom_model_active_deployment_endpoint.dart';

class const GetAgentPlatformCustomModelsCustomModelActiveDeployment({
  /// Timestamp when the deployment was created.
  required final pulumi.Input<String> createdAt,

  /// Endpoint URLs exposed by the deployment.
  required final pulumi.Input<
    List<GetAgentPlatformCustomModelsCustomModelActiveDeploymentEndpoint>
  >
  endpoints,

  /// ID of the dedicated inference deployment.
  required final pulumi.Input<String> id,

  /// Name of the dedicated inference deployment.
  required final pulumi.Input<String> name,

  /// Region slug of the dedicated inference deployment.
  required final pulumi.Input<String> regionSlug,

  /// Current state of the deployment.
  required final pulumi.Input<String> state,

  /// Timestamp when the deployment was last updated.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'endpoints':
          pulumi.Input.mapInputValue<
            List<
              GetAgentPlatformCustomModelsCustomModelActiveDeploymentEndpoint
            >,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformCustomModelsCustomModelActiveDeploymentEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'name': name,
      'regionSlug': regionSlug,
      'state': state,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      endpoints: pulumi.decodeInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsCustomModelActiveDeploymentEndpoint
              .fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      regionSlug: pulumi.decodeInput(map['regionSlug'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
