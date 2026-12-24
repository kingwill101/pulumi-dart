import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_partition_scheme.dart';
import 'scaling_policy.dart';
import 'service_correlation.dart';
import 'service_load_metric.dart';
import 'service_placement_invalid_domain_policy.dart';
import 'service_placement_non_partially_place_service_policy.dart';
import 'service_placement_prefer_primary_domain_policy.dart';
import 'service_placement_require_domain_distribution_policy.dart';
import 'service_placement_required_domain_policy.dart';
import 'singleton_partition_scheme.dart';
import 'uniform_int64_range_partition_scheme.dart';

/// The properties of a stateless service resource.
class const StatelessServiceProperties({
  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<ServiceCorrelation>?>? correlationScheme,

  /// Specifies the move cost for the service.
  final pulumi.Input<dynamic>? defaultMoveCost,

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

  /// Scaling policies for this service.
  final pulumi.Input<List<ScalingPolicy>?>? scalingPolicies,

  /// Dns name used for the service. If this is specified, then the DNS name can be used to return the IP addresses of service endpoints for application layer protocols (e.g., HTTP).
  /// When updating serviceDnsName, old name may be temporarily resolvable. However, rely on new name.
  /// When removing serviceDnsName, removed name may temporarily be resolvable. Do not rely on the name being unresolvable.
  final pulumi.Input<String?>? serviceDnsName,

  /// The kind of service (Stateless or Stateful).
  /// Expected value is 'Stateless'.
  required final pulumi.Input<String> serviceKind,

  /// The service load metrics is given as an array of ServiceLoadMetric objects.
  final pulumi.Input<List<ServiceLoadMetric>?>? serviceLoadMetrics,

  /// The activation Mode of the service package
  final pulumi.Input<dynamic>? servicePackageActivationMode,

  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<dynamic>?>? servicePlacementPolicies,

  /// The name of the service type
  required final pulumi.Input<String> serviceTypeName,
}) {
  /// Typed view of [partitionDescription].
  pulumi.Output<StatelessServicePropertiesPartitionDescriptionUnion>
  get partitionDescriptionValue => pulumi
      .decodeUnionInput<StatelessServicePropertiesPartitionDescriptionUnion>(
        partitionDescription,
        StatelessServicePropertiesPartitionDescriptionUnion.fromValue,
      );

  /// Typed view of [servicePlacementPolicies].
  pulumi.Output<List<StatelessServicePropertiesServicePlacementPoliciesUnion>?>?
  get servicePlacementPoliciesValue => servicePlacementPolicies
      ?.toOutput()
      .apply<List<StatelessServicePropertiesServicePlacementPoliciesUnion>?>(
        (value) =>
            pulumi.decodeOptional<
              List<StatelessServicePropertiesServicePlacementPoliciesUnion>
            >(
              value,
              (items) =>
                  pulumi.decodeList<
                    StatelessServicePropertiesServicePlacementPoliciesUnion
                  >(
                    items,
                    StatelessServicePropertiesServicePlacementPoliciesUnion
                        .fromValue,
                  ),
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'correlationScheme':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceCorrelation>,
            List<Map<String, dynamic>>
          >(
            correlationScheme,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceCorrelation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultMoveCost': ?defaultMoveCost,
      'instanceCount': instanceCount,
      'minInstanceCount': ?minInstanceCount,
      'minInstancePercentage': ?minInstancePercentage,
      'partitionDescription': partitionDescription,
      'placementConstraints': ?placementConstraints,
      'scalingPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScalingPolicy>,
            List<Map<String, dynamic>>
          >(
            scalingPolicies,
            (value) =>
                pulumi.Input.encodeList<ScalingPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'serviceDnsName': ?serviceDnsName,
      'serviceKind': serviceKind,
      'serviceLoadMetrics':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceLoadMetric>,
            List<Map<String, dynamic>>
          >(
            serviceLoadMetrics,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceLoadMetric,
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
        (value) => pulumi.decodeObjectList(value, ServiceCorrelation.fromMap),
      ),
      defaultMoveCost: pulumi.decodeOptionalInput(
        map['defaultMoveCost'],
        (value) => value,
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
      scalingPolicies: pulumi.decodeOptionalInput(
        map['scalingPolicies'],
        (value) => pulumi.decodeObjectList(value, ScalingPolicy.fromMap),
      ),
      serviceDnsName: pulumi.decodeOptionalInput(
        map['serviceDnsName'],
        pulumi.decodeString,
      ),
      serviceKind: pulumi.decodeInput(map['serviceKind'], pulumi.decodeString),
      serviceLoadMetrics: pulumi.decodeOptionalInput(
        map['serviceLoadMetrics'],
        (value) => pulumi.decodeObjectList(value, ServiceLoadMetric.fromMap),
      ),
      servicePackageActivationMode: pulumi.decodeOptionalInput(
        map['servicePackageActivationMode'],
        (value) => value,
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
sealed class StatelessServicePropertiesPartitionDescriptionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatelessServicePropertiesPartitionDescriptionUnion item => item,
    NamedPartitionScheme item =>
      StatelessServicePropertiesPartitionDescriptionUnionAsNamedPartitionScheme(
        item,
      ),
    SingletonPartitionScheme item =>
      StatelessServicePropertiesPartitionDescriptionUnionAsSingletonPartitionScheme(
        item,
      ),
    UniformInt64RangePartitionScheme item =>
      StatelessServicePropertiesPartitionDescriptionUnionAsUniformInt64RangePartitionScheme(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatelessServicePropertiesPartitionDescriptionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatelessServicePropertiesPartitionDescriptionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['partitionScheme']) {
    'Named' =>
      StatelessServicePropertiesPartitionDescriptionUnionAsNamedPartitionScheme(
        NamedPartitionScheme.fromMap(map),
      ),
    'Singleton' =>
      StatelessServicePropertiesPartitionDescriptionUnionAsSingletonPartitionScheme(
        SingletonPartitionScheme.fromMap(map),
      ),
    'UniformInt64Range' =>
      StatelessServicePropertiesPartitionDescriptionUnionAsUniformInt64RangePartitionScheme(
        UniformInt64RangePartitionScheme.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatelessServicePropertiesPartitionDescriptionUnion discriminator',
    ),
  };
}

final class const StatelessServicePropertiesPartitionDescriptionUnionAsNamedPartitionScheme(
  final NamedPartitionScheme value,
) extends StatelessServicePropertiesPartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Named',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesPartitionDescriptionUnionAsSingletonPartitionScheme(
  final SingletonPartitionScheme value,
) extends StatelessServicePropertiesPartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Singleton',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesPartitionDescriptionUnionAsUniformInt64RangePartitionScheme(
  final UniformInt64RangePartitionScheme value,
) extends StatelessServicePropertiesPartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'UniformInt64Range',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class StatelessServicePropertiesServicePlacementPoliciesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatelessServicePropertiesServicePlacementPoliciesUnion item => item,
    ServicePlacementInvalidDomainPolicy item =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicy(
        item,
      ),
    ServicePlacementNonPartiallyPlaceServicePolicy item =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicy(
        item,
      ),
    ServicePlacementPreferPrimaryDomainPolicy item =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicy(
        item,
      ),
    ServicePlacementRequiredDomainPolicy item =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicy(
        item,
      ),
    ServicePlacementRequireDomainDistributionPolicy item =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicy(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatelessServicePropertiesServicePlacementPoliciesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatelessServicePropertiesServicePlacementPoliciesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'InvalidDomain' =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicy(
        ServicePlacementInvalidDomainPolicy.fromMap(map),
      ),
    'NonPartiallyPlaceService' =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicy(
        ServicePlacementNonPartiallyPlaceServicePolicy.fromMap(map),
      ),
    'PreferredPrimaryDomain' =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicy(
        ServicePlacementPreferPrimaryDomainPolicy.fromMap(map),
      ),
    'RequiredDomain' =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicy(
        ServicePlacementRequiredDomainPolicy.fromMap(map),
      ),
    'RequiredDomainDistribution' =>
      StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicy(
        ServicePlacementRequireDomainDistributionPolicy.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatelessServicePropertiesServicePlacementPoliciesUnion discriminator',
    ),
  };
}

final class const StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementInvalidDomainPolicy(
  final ServicePlacementInvalidDomainPolicy value,
) extends StatelessServicePropertiesServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'InvalidDomain', ...value.toMap()};
}

final class const StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementNonPartiallyPlaceServicePolicy(
  final ServicePlacementNonPartiallyPlaceServicePolicy value,
) extends StatelessServicePropertiesServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'NonPartiallyPlaceService',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementPreferPrimaryDomainPolicy(
  final ServicePlacementPreferPrimaryDomainPolicy value,
) extends StatelessServicePropertiesServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PreferredPrimaryDomain',
    ...value.toMap(),
  };
}

final class const StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementRequiredDomainPolicy(
  final ServicePlacementRequiredDomainPolicy value,
) extends StatelessServicePropertiesServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'RequiredDomain', ...value.toMap()};
}

final class const StatelessServicePropertiesServicePlacementPoliciesUnionAsServicePlacementRequireDomainDistributionPolicy(
  final ServicePlacementRequireDomainDistributionPolicy value,
) extends StatelessServicePropertiesServicePlacementPoliciesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'RequiredDomainDistribution',
    ...value.toMap(),
  };
}
