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

/// The properties of a stateless service resource.
class const StatelessServicePropertiesResponse({
  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<ServiceCorrelationResponse>?>? correlationScheme,

  /// Specifies the move cost for the service.
  final pulumi.Input<String?>? defaultMoveCost,

  /// The instance count.
  required final pulumi.Input<int> instanceCount,

  /// MinInstanceCount is the minimum number of instances that must be up to meet the EnsureAvailability safety check during operations like upgrade or deactivate node. The actual number that is used is max( MinInstanceCount, ceil( MinInstancePercentage/100.0 * InstanceCount) ). Note, if InstanceCount is set to -1, during MinInstanceCount computation -1 is first converted into the number of nodes on which the instances are allowed to be placed according to the placement constraints on the service.
  final pulumi.Input<int?>? minInstanceCount,

  /// MinInstancePercentage is the minimum percentage of InstanceCount that must be up to meet the EnsureAvailability safety check during operations like upgrade or deactivate node. The actual number that is used is max( MinInstanceCount, ceil( MinInstancePercentage/100.0 * InstanceCount) ). Note, if InstanceCount is set to -1, during MinInstancePercentage computation, -1 is first converted into the number of nodes on which the instances are allowed to be placed according to the placement constraints on the service.
  final pulumi.Input<int?>? minInstancePercentage,

  /// Describes how the service is partitioned.
  required final pulumi.Input<dynamic> partitionDescription,

  /// The placement constraints as a string. Placement constraints are boolean expressions on node properties and allow for restricting a service to particular nodes based on the service requirements. For example, to place a service on nodes where NodeType is blue specify the following: "NodeColor == blue)".
  final pulumi.Input<String?>? placementConstraints,

  /// The current deployment or provisioning state, which only appears in the response
  required final pulumi.Input<String> provisioningState,

  /// Scaling policies for this service.
  final pulumi.Input<List<ScalingPolicyResponse>?>? scalingPolicies,

  /// Dns name used for the service. If this is specified, then the DNS name can be used to return the IP addresses of service endpoints for application layer protocols (e.g., HTTP).
  /// When updating serviceDnsName, old name may be temporarily resolvable. However, rely on new name.
  /// When removing serviceDnsName, removed name may temporarily be resolvable. Do not rely on the name being unresolvable.
  final pulumi.Input<String?>? serviceDnsName,

  /// The kind of service (Stateless or Stateful).
  /// Expected value is 'Stateless'.
  required final pulumi.Input<String> serviceKind,

  /// The service load metrics is given as an array of ServiceLoadMetric objects.
  final pulumi.Input<List<ServiceLoadMetricResponse>?>? serviceLoadMetrics,

  /// The activation Mode of the service package
  final pulumi.Input<String?>? servicePackageActivationMode,

  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<dynamic>?>? servicePlacementPolicies,

  /// The name of the service type
  required final pulumi.Input<String> serviceTypeName,
}) {
  /// Typed view of [partitionDescription].
  pulumi.Output<StatelessServicePropertiesResponsePartitionDescriptionUnion>
  get partitionDescriptionValue =>
      pulumi.decodeUnionInput<
        StatelessServicePropertiesResponsePartitionDescriptionUnion
      >(
        partitionDescription,
        StatelessServicePropertiesResponsePartitionDescriptionUnion.fromValue,
      );

  /// Typed view of [servicePlacementPolicies].
  pulumi.Output<
    List<StatelessServicePropertiesResponseServicePlacementPoliciesUnion>?
  >?
  get servicePlacementPoliciesValue =>
      servicePlacementPolicies?.toOutput().apply<
        List<StatelessServicePropertiesResponseServicePlacementPoliciesUnion>?
      >(
        (value) =>
            pulumi.decodeOptional<
              List<
                StatelessServicePropertiesResponseServicePlacementPoliciesUnion
              >
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    StatelessServicePropertiesResponseServicePlacementPoliciesUnion
                  >(
                    items,
                    StatelessServicePropertiesResponseServicePlacementPoliciesUnion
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
      'instanceCount': instanceCount,
      'minInstanceCount': ?minInstanceCount,
      'minInstancePercentage': ?minInstancePercentage,
      'partitionDescription': partitionDescription,
      'placementConstraints': ?placementConstraints,
      'provisioningState': provisioningState,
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
      'serviceTypeName': serviceTypeName,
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
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstancePercentage: pulumi.decodeOptionalInput(
        map['minInstancePercentage'],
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
      serviceTypeName: pulumi.decodeInput(
        map['serviceTypeName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'partitionScheme' wire property.
sealed class StatelessServicePropertiesResponsePartitionDescriptionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatelessServicePropertiesResponsePartitionDescriptionUnion item => item,
    NamedPartitionSchemeResponse item =>
      StatelessServicePropertiesResponsePartitionDescriptionUnionAsNamedPartitionSchemeResponse(
        item,
      ),
    SingletonPartitionSchemeResponse item =>
      StatelessServicePropertiesResponsePartitionDescriptionUnionAsSingletonPartitionSchemeResponse(
        item,
      ),
    UniformInt64RangePartitionSchemeResponse item =>
      StatelessServicePropertiesResponsePartitionDescriptionUnionAsUniformInt64RangePartitionSchemeResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatelessServicePropertiesResponsePartitionDescriptionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatelessServicePropertiesResponsePartitionDescriptionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['partitionScheme']) {
    'Named' =>
      StatelessServicePropertiesResponsePartitionDescriptionUnionAsNamedPartitionSchemeResponse(
        NamedPartitionSchemeResponse.fromMap(map),
      ),
    'Singleton' =>
      StatelessServicePropertiesResponsePartitionDescriptionUnionAsSingletonPartitionSchemeResponse(
        SingletonPartitionSchemeResponse.fromMap(map),
      ),
    'UniformInt64Range' =>
      StatelessServicePropertiesResponsePartitionDescriptionUnionAsUniformInt64RangePartitionSchemeResponse(
        UniformInt64RangePartitionSchemeResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatelessServicePropertiesResponsePartitionDescriptionUnion discriminator',
    ),
  };
}

final class const StatelessServicePropertiesResponsePartitionDescriptionUnionAsNamedPartitionSchemeResponse(
  final NamedPartitionSchemeResponse value,
) extends StatelessServicePropertiesResponsePartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Named',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesResponsePartitionDescriptionUnionAsSingletonPartitionSchemeResponse(
  final SingletonPartitionSchemeResponse value,
) extends StatelessServicePropertiesResponsePartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Singleton',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesResponsePartitionDescriptionUnionAsUniformInt64RangePartitionSchemeResponse(
  final UniformInt64RangePartitionSchemeResponse value,
) extends StatelessServicePropertiesResponsePartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'UniformInt64Range',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class StatelessServicePropertiesResponseServicePlacementPoliciesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatelessServicePropertiesResponseServicePlacementPoliciesUnion item =>
      item,
    ServicePlacementInvalidDomainPolicyResponse item =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicyResponse(
        item,
      ),
    ServicePlacementNonPartiallyPlaceServicePolicyResponse item =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicyResponse(
        item,
      ),
    ServicePlacementPreferPrimaryDomainPolicyResponse item =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicyResponse(
        item,
      ),
    ServicePlacementRequiredDomainPolicyResponse item =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicyResponse(
        item,
      ),
    ServicePlacementRequireDomainDistributionPolicyResponse item =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicyResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatelessServicePropertiesResponseServicePlacementPoliciesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatelessServicePropertiesResponseServicePlacementPoliciesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'InvalidDomain' =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicyResponse(
        ServicePlacementInvalidDomainPolicyResponse.fromMap(map),
      ),
    'NonPartiallyPlaceService' =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicyResponse(
        ServicePlacementNonPartiallyPlaceServicePolicyResponse.fromMap(map),
      ),
    'PreferredPrimaryDomain' =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicyResponse(
        ServicePlacementPreferPrimaryDomainPolicyResponse.fromMap(map),
      ),
    'RequiredDomain' =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicyResponse(
        ServicePlacementRequiredDomainPolicyResponse.fromMap(map),
      ),
    'RequiredDomainDistribution' =>
      StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicyResponse(
        ServicePlacementRequireDomainDistributionPolicyResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatelessServicePropertiesResponseServicePlacementPoliciesUnion discriminator',
    ),
  };
}

final class const StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicyResponse(
  final ServicePlacementInvalidDomainPolicyResponse value,
) extends StatelessServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InvalidDomain', ...value.toMap()};
}

final class const StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicyResponse(
  final ServicePlacementNonPartiallyPlaceServicePolicyResponse value,
) extends StatelessServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'NonPartiallyPlaceService',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicyResponse(
  final ServicePlacementPreferPrimaryDomainPolicyResponse value,
) extends StatelessServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PreferredPrimaryDomain',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicyResponse(
  final ServicePlacementRequiredDomainPolicyResponse value,
) extends StatelessServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RequiredDomain', ...value.toMap()};
}

final class const StatelessServicePropertiesResponseServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicyResponse(
  final ServicePlacementRequireDomainDistributionPolicyResponse value,
) extends StatelessServicePropertiesResponseServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RequiredDomainDistribution',
    ...value.toMap(),
  };
}
