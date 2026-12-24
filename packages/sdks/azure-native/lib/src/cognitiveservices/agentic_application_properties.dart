import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_reference_properties.dart';
import 'application_traffic_routing_policy.dart';
import 'assigned_identity.dart';
import 'channels_built_in_authorization_policy.dart';
import 'organization_shared_built_in_authorization_policy.dart';
import 'role_based_built_in_authorization_policy.dart';

/// Resource type representing an agentic application as a management construct.
class const AgenticApplicationProperties({
  /// The EntraId Agentic Blueprint of the application.
  final pulumi.Input<AssignedIdentity?>? agentIdentityBlueprint,

  /// The list of agent definitions comprising this application, returned as references to the objects under the parent project; use this to obtain a flat list of all agent-version pairs represented by this application.
  final pulumi.Input<List<AgentReferenceProperties>?>? agents,

  /// Gets or sets the authorization policy associated with this agentic application instance.
  final pulumi.Input<dynamic>? authorizationPolicy,

  /// The application's dedicated invocation endpoint.
  final pulumi.Input<String?>? baseUrl,

  /// The (default) agent instance identity of the application.
  final pulumi.Input<AssignedIdentity?>? defaultInstanceIdentity,

  /// The asset description text.
  final pulumi.Input<String?>? description,

  /// The display name of the application.
  final pulumi.Input<String?>? displayName,

  /// Tag dictionary. Tags can be added, removed, and updated.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Gets or sets the traffic routing policy for the application's deployments.
  final pulumi.Input<ApplicationTrafficRoutingPolicy?>? trafficRoutingPolicy,
}) {
  /// Typed view of [authorizationPolicy].
  pulumi.Output<AgenticApplicationPropertiesAuthorizationPolicyUnion?>?
  get authorizationPolicyValue => switch (authorizationPolicy) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        AgenticApplicationPropertiesAuthorizationPolicyUnion?
      >(
        input,
        (value) => value == null
            ? null
            : AgenticApplicationPropertiesAuthorizationPolicyUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentIdentityBlueprint':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedIdentity,
            Map<String, dynamic>
          >(agentIdentityBlueprint, (value) => value.toMap()),
      'agents':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentReferenceProperties>,
            List<Map<String, dynamic>>
          >(
            agents,
            (value) =>
                pulumi.Input.encodeList<
                  AgentReferenceProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'authorizationPolicy': ?authorizationPolicy,
      'baseUrl': ?baseUrl,
      'defaultInstanceIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            AssignedIdentity,
            Map<String, dynamic>
          >(defaultInstanceIdentity, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'tags': ?tags,
      'trafficRoutingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTrafficRoutingPolicy,
            Map<String, dynamic>
          >(trafficRoutingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentIdentityBlueprint: pulumi.decodeOptionalObjectInput(
        map['agentIdentityBlueprint'],
        AssignedIdentity.fromMap,
      ),
      agents: pulumi.decodeOptionalInput(
        map['agents'],
        (value) =>
            pulumi.decodeObjectList(value, AgentReferenceProperties.fromMap),
      ),
      authorizationPolicy: pulumi.decodeOptionalInput(
        map['authorizationPolicy'],
        (value) => value,
      ),
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
      defaultInstanceIdentity: pulumi.decodeOptionalObjectInput(
        map['defaultInstanceIdentity'],
        AssignedIdentity.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficRoutingPolicy: pulumi.decodeOptionalObjectInput(
        map['trafficRoutingPolicy'],
        ApplicationTrafficRoutingPolicy.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class AgenticApplicationPropertiesAuthorizationPolicyUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AgenticApplicationPropertiesAuthorizationPolicyUnion item => item,
    ChannelsBuiltInAuthorizationPolicy item =>
      AgenticApplicationPropertiesAuthorizationPolicyUnionAsChannelsBuiltInAuthorizationPolicy(
        item,
      ),
    RoleBasedBuiltInAuthorizationPolicy item =>
      AgenticApplicationPropertiesAuthorizationPolicyUnionAsRoleBasedBuiltInAuthorizationPolicy(
        item,
      ),
    OrganizationSharedBuiltInAuthorizationPolicy item =>
      AgenticApplicationPropertiesAuthorizationPolicyUnionAsOrganizationSharedBuiltInAuthorizationPolicy(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AgenticApplicationPropertiesAuthorizationPolicyUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AgenticApplicationPropertiesAuthorizationPolicyUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Channels' =>
      AgenticApplicationPropertiesAuthorizationPolicyUnionAsChannelsBuiltInAuthorizationPolicy(
        ChannelsBuiltInAuthorizationPolicy.fromMap(map),
      ),
    'Default' =>
      AgenticApplicationPropertiesAuthorizationPolicyUnionAsRoleBasedBuiltInAuthorizationPolicy(
        RoleBasedBuiltInAuthorizationPolicy.fromMap(map),
      ),
    'OrganizationScope' =>
      AgenticApplicationPropertiesAuthorizationPolicyUnionAsOrganizationSharedBuiltInAuthorizationPolicy(
        OrganizationSharedBuiltInAuthorizationPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AgenticApplicationPropertiesAuthorizationPolicyUnion discriminator',
    ),
  };
}

final class const AgenticApplicationPropertiesAuthorizationPolicyUnionAsChannelsBuiltInAuthorizationPolicy(
  final ChannelsBuiltInAuthorizationPolicy value,
) extends AgenticApplicationPropertiesAuthorizationPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Channels', ...value.toMap()};
}

final class const AgenticApplicationPropertiesAuthorizationPolicyUnionAsRoleBasedBuiltInAuthorizationPolicy(
  final RoleBasedBuiltInAuthorizationPolicy value,
) extends AgenticApplicationPropertiesAuthorizationPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Default', ...value.toMap()};
}

final class const AgenticApplicationPropertiesAuthorizationPolicyUnionAsOrganizationSharedBuiltInAuthorizationPolicy(
  final OrganizationSharedBuiltInAuthorizationPolicy value,
) extends AgenticApplicationPropertiesAuthorizationPolicyUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OrganizationScope',
    ...value.toMap(),
  };
}
