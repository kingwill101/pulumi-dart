import 'package:pulumi/pulumi.dart' as pulumi;

import 'named_partition_scheme.dart';
import 'scaling_policy.dart';
import 'service_correlation.dart';
import 'service_load_metric.dart';
import 'singleton_partition_scheme.dart';
import 'uniform_int64_range_partition_scheme.dart';

/// The properties of a stateful service resource.
class const StatefulServiceProperties({
  /// A list that describes the correlation of the service with other services.
  final pulumi.Input<List<ServiceCorrelation>?>? correlationScheme,

  /// Specifies the move cost for the service.
  final pulumi.Input<dynamic>? defaultMoveCost,

  /// A flag indicating whether this is a persistent service which stores states on the local disk. If it is then the value of this property is true, if not it is false.
  final pulumi.Input<bool?>? hasPersistedState,

  /// The minimum replica set size as a number.
  final pulumi.Input<int?>? minReplicaSetSize,

  /// Describes how the service is partitioned.
  required final pulumi.Input<dynamic> partitionDescription,

  /// The placement constraints as a string. Placement constraints are boolean expressions on node properties and allow for restricting a service to particular nodes based on the service requirements. For example, to place a service on nodes where NodeType is blue specify the following: "NodeColor == blue)".
  final pulumi.Input<String?>? placementConstraints,

  /// The maximum duration for which a partition is allowed to be in a state of quorum loss, represented in ISO 8601 format "hh:mm:ss".
  final pulumi.Input<String?>? quorumLossWaitDuration,

  /// The duration between when a replica goes down and when a new replica is created, represented in ISO 8601 format "hh:mm:ss".
  final pulumi.Input<String?>? replicaRestartWaitDuration,

  /// Scaling policies for this service.
  final pulumi.Input<List<ScalingPolicy>?>? scalingPolicies,

  /// Dns name used for the service. If this is specified, then the DNS name can be used to return the IP addresses of service endpoints for application layer protocols (e.g., HTTP).
  /// When updating serviceDnsName, old name may be temporarily resolvable. However, rely on new name.
  /// When removing serviceDnsName, removed name may temporarily be resolvable. Do not rely on the name being unresolvable.
  final pulumi.Input<String?>? serviceDnsName,

  /// The kind of service (Stateless or Stateful).
  /// Expected value is 'Stateful'.
  required final pulumi.Input<String> serviceKind,

  /// The service load metrics is given as an array of ServiceLoadMetric objects.
  final pulumi.Input<List<ServiceLoadMetric>?>? serviceLoadMetrics,

  /// The activation Mode of the service package
  final pulumi.Input<dynamic>? servicePackageActivationMode,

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
  pulumi.Output<StatefulServicePropertiesPartitionDescriptionUnion>
  get partitionDescriptionValue => pulumi
      .decodeUnionInput<StatefulServicePropertiesPartitionDescriptionUnion>(
        partitionDescription,
        StatefulServicePropertiesPartitionDescriptionUnion.fromValue,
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
      'hasPersistedState': ?hasPersistedState,
      'minReplicaSetSize': ?minReplicaSetSize,
      'partitionDescription': partitionDescription,
      'placementConstraints': ?placementConstraints,
      'quorumLossWaitDuration': ?quorumLossWaitDuration,
      'replicaRestartWaitDuration': ?replicaRestartWaitDuration,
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
        (value) => pulumi.decodeObjectList(value, ServiceCorrelation.fromMap),
      ),
      defaultMoveCost: pulumi.decodeOptionalInput(
        map['defaultMoveCost'],
        (value) => value,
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
sealed class StatefulServicePropertiesPartitionDescriptionUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatefulServicePropertiesPartitionDescriptionUnion item => item,
    NamedPartitionScheme item =>
      StatefulServicePropertiesPartitionDescriptionUnionAsNamedPartitionScheme(
        item,
      ),
    SingletonPartitionScheme item =>
      StatefulServicePropertiesPartitionDescriptionUnionAsSingletonPartitionScheme(
        item,
      ),
    UniformInt64RangePartitionScheme item =>
      StatefulServicePropertiesPartitionDescriptionUnionAsUniformInt64RangePartitionScheme(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatefulServicePropertiesPartitionDescriptionUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatefulServicePropertiesPartitionDescriptionUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['partitionScheme']) {
    'Named' =>
      StatefulServicePropertiesPartitionDescriptionUnionAsNamedPartitionScheme(
        NamedPartitionScheme.fromMap(map),
      ),
    'Singleton' =>
      StatefulServicePropertiesPartitionDescriptionUnionAsSingletonPartitionScheme(
        SingletonPartitionScheme.fromMap(map),
      ),
    'UniformInt64Range' =>
      StatefulServicePropertiesPartitionDescriptionUnionAsUniformInt64RangePartitionScheme(
        UniformInt64RangePartitionScheme.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatefulServicePropertiesPartitionDescriptionUnion discriminator',
    ),
  };
}

final class const StatefulServicePropertiesPartitionDescriptionUnionAsNamedPartitionScheme(
  final NamedPartitionScheme value,
) extends StatefulServicePropertiesPartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Named',
    ...value.toMap(),
  };
}

final class const StatefulServicePropertiesPartitionDescriptionUnionAsSingletonPartitionScheme(
  final SingletonPartitionScheme value,
) extends StatefulServicePropertiesPartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'Singleton',
    ...value.toMap(),
  };
}

final class const StatefulServicePropertiesPartitionDescriptionUnionAsUniformInt64RangePartitionScheme(
  final UniformInt64RangePartitionScheme value,
) extends StatefulServicePropertiesPartitionDescriptionUnion {
  @override
  Map<String, dynamic> toMap() => {
    'partitionScheme': 'UniformInt64Range',
    ...value.toMap(),
  };
}
