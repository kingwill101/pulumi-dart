import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_partition_scheme_response.dart';
import 'scaling_policy_response.dart';
import 'service_correlation_response.dart';
import 'service_load_metric_response.dart';
import 'service_placement_invalid_domain_policy_response.dart';
import 'service_placement_non_partially_place_service_policy_response.dart';
import 'service_placement_prefer_primary_domain_policy_response.dart';
import 'service_placement_require_domain_distribution_policy_response.dart';
import 'service_placement_required_domain_policy_response.dart';
import 'singleton_partition_scheme_response.dart';
import 'uniform_int64_range_partition_scheme_response.dart';

/// The properties of a stateful service resource.
class const StatefulServicePropertiesResponse({
  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<ServiceCorrelationResponse>?>? correlationScheme,

  /// Specifies the move cost for the service.
  final pulumi.Input<String?>? defaultMoveCost,

  /// A flag indicating whether this is a persistent service which stores states on the local disk. If it is then the value of this property is true, if not it is false.
  final pulumi.Input<bool?>? hasPersistedState,

  /// The minimum replica set size as a number.
  final pulumi.Input<int?>? minReplicaSetSize,

  /// Describes how the service is partitioned.
  required final pulumi.Input<dynamic> partitionDescription,

  /// The placement constraints as a string. Placement constraints are boolean expressions on node properties and allow for restricting a service to particular nodes based on the service requirements. For example, to place a service on nodes where NodeType is blue specify the following: "NodeColor == blue)".
  final pulumi.Input<String?>? placementConstraints,

  /// The current deployment or provisioning state, which only appears in the response
  required final pulumi.Input<String> provisioningState,

  /// The maximum duration for which a partition is allowed to be in a state of quorum loss, represented in ISO 8601 format "hh:mm:ss".
  final pulumi.Input<String?>? quorumLossWaitDuration,

  /// The duration between when a replica goes down and when a new replica is created, represented in ISO 8601 format "hh:mm:ss".
  final pulumi.Input<String?>? replicaRestartWaitDuration,

  /// Scaling policies for this service.
  final pulumi.Input<List<ScalingPolicyResponse>?>? scalingPolicies,

  /// Dns name used for the service. If this is specified, then the DNS name can be used to return the IP addresses of service endpoints for application layer protocols (e.g., HTTP).
  /// When updating serviceDnsName, old name may be temporarily resolvable. However, rely on new name.
  /// When removing serviceDnsName, removed name may temporarily be resolvable. Do not rely on the name being unresolvable.
  final pulumi.Input<String?>? serviceDnsName,

  /// The kind of service (Stateless or Stateful).
  /// Expected value is 'Stateful'.
  required final pulumi.Input<String> serviceKind,

  /// The service load metrics is given as an array of ServiceLoadMetric objects.
  final pulumi.Input<List<ServiceLoadMetricResponse>?>? serviceLoadMetrics,

  /// The activation Mode of the service package
  final pulumi.Input<String?>? servicePackageActivationMode,

  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<dynamic>?>? servicePlacementPolicies,

  /// The duration for which replicas can stay InBuild before reporting that build is stuck, represented in ISO 8601 format "hh:mm:ss".
  final pulumi.Input<String?>? servicePlacementTimeLimit,

  /// The name of the service type
  required final pulumi.Input<String> serviceTypeName,

  /// The definition on how long StandBy replicas should be maintained before being removed, represented in ISO 8601 format "hh:mm:ss".
  final pulumi.Input<String?>? standByReplicaKeepDuration,

  /// The target replica set size as a number.
  final pulumi.Input<int?>? targetReplicaSetSize,
}) {
  /// Typed view of [partitionDescription].
  pulumi.Output<StatefulServicePropertiesResponsePartitionDescriptionUnion>
  get partitionDescriptionValue =>
      pulumi.decodeUnionInput<
        StatefulServicePropertiesResponsePartitionDescriptionUnion
      >(
        partitionDescription,
        StatefulServicePropertiesResponsePartitionDescriptionUnion.fromValue,
      );

  /// Typed view of [servicePlacementPolicies].
  pulumi.Output<
    List<StatefulServicePropertiesResponseServicePlacementPoliciesUnion>?
  >?
  get servicePlacementPoliciesValue =>
      servicePlacementPolicies?.toOutput().apply<
        List<StatefulServicePropertiesResponseServicePlacementPoliciesUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                StatefulServicePropertiesResponseServicePlacementPoliciesUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    StatefulServicePropertiesResponseServicePlacementPoliciesUnion
                  >(
                    items,
                    StatefulServicePropertiesResponseServicePlacementPoliciesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationScheme':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceCorrelationResponse>,
            List<Map<String, dynamic>>
          >(
            correlationScheme,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceCorrelationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultMoveCost': ?defaultMoveCost,
      'hasPersistedState': ?hasPersistedState,
      'minReplicaSetSize': ?minReplicaSetSize,
      'partitionDescription': partitionDescription,
      'placementConstraints': ?placementConstraints,
      'provisioningState': provisioningState,
      'quorumLossWaitDuration': ?quorumLossWaitDuration,
      'replicaRestartWaitDuration': ?replicaRestartWaitDuration,
      'scalingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScalingPolicyResponse>,
            List<Map<String, dynamic>>
          >(
            scalingPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  ScalingPolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceDnsName': ?serviceDnsName,
      'serviceKind': serviceKind,
      'serviceLoadMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceLoadMetricResponse>,
            List<Map<String, dynamic>>
          >(
            serviceLoadMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceLoadMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'servicePackageActivationMode': ?servicePackageActivationMode,
      'servicePlacementPolicies': ?servicePlacementPolicies,
      'servicePlacementTimeLimit': ?servicePlacementTimeLimit,
      'serviceTypeName': serviceTypeName,
      'standByReplicaKeepDuration': ?standByReplicaKeepDuration,
      'targetReplicaSetSize': ?targetReplicaSetSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      correlationScheme: pulumi.decodeOptionalInput(
        map['correlationScheme'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceCorrelationResponse.fromMap),
      ),
      defaultMoveCost: pulumi.decodeOptionalInput(
        map['defaultMoveCost'],
        pulumi.decodeString,
      ),
      hasPersistedState: pulumi.decodeOptionalInput(
        map['hasPersistedState'],
        pulumi.decodeBool,
      ),
      minReplicaSetSize: pulumi.decodeOptionalInput(
        map['minReplicaSetSize'],
        pulumi.decodeInt,
      ),
      partitionDescription: pulumi.decodeInput(
        map['partitionDescription'],
        (value) => value,
      ),
      placementConstraints: pulumi.decodeOptionalInput(
        map['placementConstraints'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      quorumLossWaitDuration: pulumi.decodeOptionalInput(
        map['quorumLossWaitDuration'],
        pulumi.decodeString,
      ),
      replicaRestartWaitDuration: pulumi.decodeOptionalInput(
        map['replicaRestartWaitDuration'],
        pulumi.decodeString,
      ),
      scalingPolicies: pulumi.decodeOptionalInput(
        map['scalingPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, ScalingPolicyResponse.fromMap),
      ),
      serviceDnsName: pulumi.decodeOptionalInput(
        map['serviceDnsName'],
        pulumi.decodeString,
      ),
      serviceKind: pulumi.decodeInput(map['serviceKind'], pulumi.decodeString),
      serviceLoadMetrics: pulumi.decodeOptionalInput(
        map['serviceLoadMetrics'],
        (value) =>
            pulumi.decodeObjectList(value, ServiceLoadMetricResponse.fromMap),
      ),
      servicePackageActivationMode: pulumi.decodeOptionalInput(
        map['servicePackageActivationMode'],
        pulumi.decodeString,
      ),
      servicePlacementPolicies: pulumi.decodeOptionalInput(
        map['servicePlacementPolicies'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      servicePlacementTimeLimit: pulumi.decodeOptionalInput(
        map['servicePlacementTimeLimit'],
        pulumi.decodeString,
      ),
      serviceTypeName: pulumi.decodeInput(
        map['serviceTypeName'],
        pulumi.decodeString,
      ),
      standByReplicaKeepDuration: pulumi.decodeOptionalInput(
        map['standByReplicaKeepDuration'],
        pulumi.decodeString,
      ),
      targetReplicaSetSize: pulumi.decodeOptionalInput(
        map['targetReplicaSetSize'],
        pulumi.decodeInt,
      ),
    );
  }
}

/// Typed variants selected by the 'partitionScheme' wire property.
sealed class StatefulServicePropertiesResponsePartitionDescriptionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatefulServicePropertiesResponsePartitionDescriptionUnion item => item,
    NamedPartitionSchemeResponse item =>
      StatefulServicePropertiesResponsePartitionDescriptionUnionAsNamedPartitionSchemeResponse(
        item,
      ),
    SingletonPartitionSchemeResponse item =>
      StatefulServicePropertiesResponsePartitionDescriptionUnionAsSingletonPartitionSchemeResponse(
        item,
      ),
    UniformInt64RangePartitionSchemeResponse item =>
      StatefulServicePropertiesResponsePartitionDescriptionUnionAsUniformInt64RangePartitionSchemeResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatefulServicePropertiesResponsePartitionDescriptionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatefulServicePropertiesResponsePartitionDescriptionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['partitionScheme']) {
    'Named' =>
      StatefulServicePropertiesResponsePartitionDescriptionUnionAsNamedPartitionSchemeResponse(
        NamedPartitionSchemeResponse.fromMap(map),
      ),
    'Singleton' =>
      StatefulServicePropertiesResponsePartitionDescriptionUnionAsSingletonPartitionSchemeResponse(
        SingletonPartitionSchemeResponse.fromMap(map),
      ),
    'UniformInt64Range' =>
      StatefulServicePropertiesResponsePartitionDescriptionUnionAsUniformInt64RangePartitionSchemeResponse(
        UniformInt64RangePartitionSchemeResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatefulServicePropertiesResponsePartitionDescriptionUnion discriminator',
    ),
  };
}

final class const StatefulServicePropertiesResponsePartitionDescriptionUnionAsNamedPartitionSchemeResponse(
  final NamedPartitionSchemeResponse value,
) extends StatefulServicePropertiesResponsePartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Named',
    ...value.toMap(),
  };
}

final class const StatefulServicePropertiesResponsePartitionDescriptionUnionAsSingletonPartitionSchemeResponse(
  final SingletonPartitionSchemeResponse value,
) extends StatefulServicePropertiesResponsePartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Singleton',
    ...value.toMap(),
  };
}

final class const StatefulServicePropertiesResponsePartitionDescriptionUnionAsUniformInt64RangePartitionSchemeResponse(
  final UniformInt64RangePartitionSchemeResponse value,
) extends StatefulServicePropertiesResponsePartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'UniformInt64Range',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class StatefulServicePropertiesResponseServicePlacementPoliciesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatefulServicePropertiesResponseServicePlacementPoliciesUnion item => item,
    ServicePlacementInvalidDomainPolicyResponse item =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicyResponse(
        item,
      ),
    ServicePlacementNonPartiallyPlaceServicePolicyResponse item =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicyResponse(
        item,
      ),
    ServicePlacementPreferPrimaryDomainPolicyResponse item =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicyResponse(
        item,
      ),
    ServicePlacementRequiredDomainPolicyResponse item =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicyResponse(
        item,
      ),
    ServicePlacementRequireDomainDistributionPolicyResponse item =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatefulServicePropertiesResponseServicePlacementPoliciesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatefulServicePropertiesResponseServicePlacementPoliciesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'InvalidDomain' =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicyResponse(
        ServicePlacementInvalidDomainPolicyResponse.fromMap(map),
      ),
    'NonPartiallyPlaceService' =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicyResponse(
        ServicePlacementNonPartiallyPlaceServicePolicyResponse.fromMap(map),
      ),
    'PreferredPrimaryDomain' =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicyResponse(
        ServicePlacementPreferPrimaryDomainPolicyResponse.fromMap(map),
      ),
    'RequiredDomain' =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicyResponse(
        ServicePlacementRequiredDomainPolicyResponse.fromMap(map),
      ),
    'RequiredDomainDistribution' =>
      StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicyResponse(
        ServicePlacementRequireDomainDistributionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatefulServicePropertiesResponseServicePlacementPoliciesUnion discriminator',
    ),
  };
}

final class const StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicyResponse(
  final ServicePlacementInvalidDomainPolicyResponse value,
) extends StatefulServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InvalidDomain', ...value.toMap()};
}

final class const StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicyResponse(
  final ServicePlacementNonPartiallyPlaceServicePolicyResponse value,
) extends StatefulServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'NonPartiallyPlaceService',
    ...value.toMap(),
  };
}

final class const StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicyResponse(
  final ServicePlacementPreferPrimaryDomainPolicyResponse value,
) extends StatefulServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PreferredPrimaryDomain',
    ...value.toMap(),
  };
}

final class const StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicyResponse(
  final ServicePlacementRequiredDomainPolicyResponse value,
) extends StatefulServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RequiredDomain', ...value.toMap()};
}

final class const StatefulServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicyResponse(
  final ServicePlacementRequireDomainDistributionPolicyResponse value,
) extends StatefulServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RequiredDomainDistribution',
    ...value.toMap(),
  };
}
