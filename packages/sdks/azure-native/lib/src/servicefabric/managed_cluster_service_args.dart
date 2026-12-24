import 'package:pulumi/pulumi.dart' as pulumi;

import 'stateful_service_properties.dart';
import 'stateless_service_properties.dart';

/// {@template pulumi_servicefabric_managed_cluster_service_args_doc}
/// The set of arguments for ManagedClusterService.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_managed_cluster_service_args_doc}
class const ManagedClusterServiceArgs({
  /// The name of the application resource.
  required final pulumi.Input<String> applicationName,

  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// Resource location depends on the parent resource.
  final pulumi.Input<String?>? location,

  /// The service resource properties.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service resource in the format of {applicationName}~{serviceName}.
  final pulumi.Input<String?>? serviceName,

  /// Azure resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  /// Typed view of [properties].
  pulumi.Output<ManagedClusterServiceArgsPropertiesUnion?>?
  get propertiesValue => switch (properties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ManagedClusterServiceArgsPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : ManagedClusterServiceArgsPropertiesUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': applicationName,
      'clusterName': clusterName,
      'location': ?location,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
      'serviceName': ?serviceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeOptionalInput(
        map['serviceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'serviceKind' wire property.
sealed class ManagedClusterServiceArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ManagedClusterServiceArgsPropertiesUnion item => item,
    StatefulServiceProperties item =>
      ManagedClusterServiceArgsPropertiesUnionAsStatefulServiceProperties(item),
    StatelessServiceProperties item =>
      ManagedClusterServiceArgsPropertiesUnionAsStatelessServiceProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ManagedClusterServiceArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ManagedClusterServiceArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['serviceKind']) {
    'Stateful' =>
      ManagedClusterServiceArgsPropertiesUnionAsStatefulServiceProperties(
        StatefulServiceProperties.fromMap(map),
      ),
    'Stateless' =>
      ManagedClusterServiceArgsPropertiesUnionAsStatelessServiceProperties(
        StatelessServiceProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ManagedClusterServiceArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ManagedClusterServiceArgsPropertiesUnionAsStatefulServiceProperties(
  final StatefulServiceProperties value,
) extends ManagedClusterServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'serviceKind': 'Stateful', ...value.toMap()};
}

final class const ManagedClusterServiceArgsPropertiesUnionAsStatelessServiceProperties(
  final StatelessServiceProperties value,
) extends ManagedClusterServiceArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'serviceKind': 'Stateless',
    ...value.toMap(),
  };
}
