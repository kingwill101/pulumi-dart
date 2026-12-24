import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_reference_properties_response.dart';
import 'application_traffic_routing_policy_response.dart';
import 'assigned_identity_response.dart';
import 'channels_built_in_authorization_policy_response.dart';
import 'organization_shared_built_in_authorization_policy_response.dart';
import 'role_based_built_in_authorization_policy_response.dart';

/// Resource type representing an agentic application as a management construct.
class const AgenticApplicationPropertiesResponse({
  /// The EntraId Agentic Blueprint of the application.
  final pulumi.Input<AssignedIdentityResponse?>? agentIdentityBlueprint,

  /// The list of agent definitions comprising this application, returned as references to the objects under the parent project; use this to obtain a flat list of all agent-version pairs represented by this application.
  final pulumi.Input<List<AgentReferencePropertiesResponse>?>? agents,

  /// Gets or sets the authorization policy associated with this agentic application instance.
  final pulumi.Input<dynamic>? authorizationPolicy,

  /// The application's dedicated invocation endpoint.
  final pulumi.Input<String?>? baseUrl,

  /// The (default) agent instance identity of the application.
  final pulumi.Input<AssignedIdentityResponse?>? defaultInstanceIdentity,

  /// The asset description text.
  final pulumi.Input<String?>? description,

  /// The display name of the application.
  final pulumi.Input<String?>? displayName,

  /// Enabledstate of the application.
  required final pulumi.Input<bool> isEnabled,

  /// Provisioning state of the application.
  required final pulumi.Input<String> provisioningState,

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the traffic routing policy for the application's deployments.
  final pulumi.Input<ApplicationTrafficRoutingPolicyResponse?>?
  trafficRoutingPolicy,
}) {
  /// Typed view of [authorizationPolicy].
  pulumi.Output<AgenticApplicationPropertiesResponseAuthorizationPolicyUnion?>?
  get authorizationPolicyValue => switch (authorizationPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AgenticApplicationPropertiesResponseAuthorizationPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AgenticApplicationPropertiesResponseAuthorizationPolicyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentIdentityBlueprint':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedIdentityResponse,
            Map<String, dynamic>
          >(agentIdentityBlueprint, (value) => value.toMap()),
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentReferencePropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            agents,
            (value) =>
                pulumi.Input.encodeList<
                  AgentReferencePropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authorizationPolicy': ?authorizationPolicy,
      'baseUrl': ?baseUrl,
      'defaultInstanceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedIdentityResponse,
            Map<String, dynamic>
          >(defaultInstanceIdentity, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'isEnabled': isEnabled,
      'provisioningState': provisioningState,
      'tags': ?tags,
      'trafficRoutingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTrafficRoutingPolicyResponse,
            Map<String, dynamic>
          >(trafficRoutingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentIdentityBlueprint: pulumi.decodeOptionalObjectInput(
        map['agentIdentityBlueprint'],
        AssignedIdentityResponse.fromMap,
      ),
      agents: pulumi.decodeOptionalInput(
        map['agents'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentReferencePropertiesResponse.fromMap,
        ),
      ),
      authorizationPolicy: pulumi.decodeOptionalInput(
        map['authorizationPolicy'],
        (value) => value,
      ),
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
      defaultInstanceIdentity: pulumi.decodeOptionalObjectInput(
        map['defaultInstanceIdentity'],
        AssignedIdentityResponse.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isEnabled: pulumi.decodeInput(map['isEnabled'], pulumi.decodeBool),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficRoutingPolicy: pulumi.decodeOptionalObjectInput(
        map['trafficRoutingPolicy'],
        ApplicationTrafficRoutingPolicyResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AgenticApplicationPropertiesResponseAuthorizationPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AgenticApplicationPropertiesResponseAuthorizationPolicyUnion item => item,
    ChannelsBuiltInAuthorizationPolicyResponse item =>
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsChannelsBuiltInAuthorizationPolicyResponse(
        item,
      ),
    RoleBasedBuiltInAuthorizationPolicyResponse item =>
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsRoleBasedBuiltInAuthorizationPolicyResponse(
        item,
      ),
    OrganizationSharedBuiltInAuthorizationPolicyResponse item =>
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsOrganizationSharedBuiltInAuthorizationPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AgenticApplicationPropertiesResponseAuthorizationPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Channels' =>
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsChannelsBuiltInAuthorizationPolicyResponse(
        ChannelsBuiltInAuthorizationPolicyResponse.fromMap(map),
      ),
    'Default' =>
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsRoleBasedBuiltInAuthorizationPolicyResponse(
        RoleBasedBuiltInAuthorizationPolicyResponse.fromMap(map),
      ),
    'OrganizationScope' =>
      AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsOrganizationSharedBuiltInAuthorizationPolicyResponse(
        OrganizationSharedBuiltInAuthorizationPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AgenticApplicationPropertiesResponseAuthorizationPolicyUnion discriminator',
    ),
  };
}

final class const AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsChannelsBuiltInAuthorizationPolicyResponse(
  final ChannelsBuiltInAuthorizationPolicyResponse value,
) extends AgenticApplicationPropertiesResponseAuthorizationPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Channels', ...value.toMap()};
}

final class const AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsRoleBasedBuiltInAuthorizationPolicyResponse(
  final RoleBasedBuiltInAuthorizationPolicyResponse value,
) extends AgenticApplicationPropertiesResponseAuthorizationPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Default', ...value.toMap()};
}

final class const AgenticApplicationPropertiesResponseAuthorizationPolicyUnionAsOrganizationSharedBuiltInAuthorizationPolicyResponse(
  final OrganizationSharedBuiltInAuthorizationPolicyResponse value,
) extends AgenticApplicationPropertiesResponseAuthorizationPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OrganizationScope',
    ...value.toMap(),
  };
}
