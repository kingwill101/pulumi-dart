import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_configure_cvm_job_properties.dart';
import 'hci_configure_sdn_integration_job_properties.dart';

/// {@template pulumi_azurestackhci_cluster_job_args_doc}
/// The set of arguments for ClusterJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_cluster_job_args_doc}
class const ClusterJobArgs({
  /// The name of the cluster.
  required final pulumi.Input<String> clusterName,

  /// Name of ClusterJob
  final pulumi.Input<String?>? jobsName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ClusterJobArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<ClusterJobArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : ClusterJobArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'jobsName': ?jobsName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      jobsName: pulumi.decodeOptionalInput(
        map['jobsName'],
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
    );
  }
}

/// Typed variants selected by the 'jobType' wire property.
sealed class ClusterJobArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ClusterJobArgsPropertiesUnion item => item,
    HciConfigureCvmJobProperties item =>
      ClusterJobArgsPropertiesUnionAsHciConfigureCvmJobProperties(item),
    HciConfigureSdnIntegrationJobProperties item =>
      ClusterJobArgsPropertiesUnionAsHciConfigureSdnIntegrationJobProperties(
        item,
      ),
    Map map => pulumi.decodeObject(map, ClusterJobArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid ClusterJobArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'ConfigureCVM' =>
      ClusterJobArgsPropertiesUnionAsHciConfigureCvmJobProperties(
        HciConfigureCvmJobProperties.fromMap(map),
      ),
    'ConfigureSdnIntegration' =>
      ClusterJobArgsPropertiesUnionAsHciConfigureSdnIntegrationJobProperties(
        HciConfigureSdnIntegrationJobProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ClusterJobArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ClusterJobArgsPropertiesUnionAsHciConfigureCvmJobProperties(
  final HciConfigureCvmJobProperties value,
) extends ClusterJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'ConfigureCVM', ...value.toMap()};
}

final class const ClusterJobArgsPropertiesUnionAsHciConfigureSdnIntegrationJobProperties(
  final HciConfigureSdnIntegrationJobProperties value,
) extends ClusterJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobType': 'ConfigureSdnIntegration',
    ...value.toMap(),
  };
}
