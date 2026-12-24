import 'package:pulumi/pulumi.dart' as pulumi;

import 'download_os_job_properties.dart';
import 'edge_machine_collect_log_job_properties.dart';
import 'edge_machine_remote_support_job_properties.dart';
import 'provision_os_job_properties.dart';

/// {@template pulumi_azurestackhci_edge_machine_job_args_doc}
/// The set of arguments for EdgeMachineJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_edge_machine_job_args_doc}
class const EdgeMachineJobArgs({
  /// Name of Device
  required final pulumi.Input<String> edgeMachineName,

  /// Name of EdgeMachineJob
  final pulumi.Input<String?>? jobsName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<dynamic>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<EdgeMachineJobArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<EdgeMachineJobArgsPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : EdgeMachineJobArgsPropertiesUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeMachineName': edgeMachineName,
      'jobsName': ?jobsName,
      'properties': ?properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeMachineName: pulumi.decodeInput(
        map['edgeMachineName'],
        pulumi.decodeString,
      ),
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
sealed class EdgeMachineJobArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    EdgeMachineJobArgsPropertiesUnion item => item,
    EdgeMachineCollectLogJobProperties item =>
      EdgeMachineJobArgsPropertiesUnionAsEdgeMachineCollectLogJobProperties(
        item,
      ),
    DownloadOsJobProperties item =>
      EdgeMachineJobArgsPropertiesUnionAsDownloadOsJobProperties(item),
    ProvisionOsJobProperties item =>
      EdgeMachineJobArgsPropertiesUnionAsProvisionOsJobProperties(item),
    EdgeMachineRemoteSupportJobProperties item =>
      EdgeMachineJobArgsPropertiesUnionAsEdgeMachineRemoteSupportJobProperties(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      EdgeMachineJobArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid EdgeMachineJobArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'CollectLog' =>
      EdgeMachineJobArgsPropertiesUnionAsEdgeMachineCollectLogJobProperties(
        EdgeMachineCollectLogJobProperties.fromMap(map),
      ),
    'DownloadOs' => EdgeMachineJobArgsPropertiesUnionAsDownloadOsJobProperties(
      DownloadOsJobProperties.fromMap(map),
    ),
    'ProvisionOs' =>
      EdgeMachineJobArgsPropertiesUnionAsProvisionOsJobProperties(
        ProvisionOsJobProperties.fromMap(map),
      ),
    'RemoteSupport' =>
      EdgeMachineJobArgsPropertiesUnionAsEdgeMachineRemoteSupportJobProperties(
        EdgeMachineRemoteSupportJobProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown EdgeMachineJobArgsPropertiesUnion discriminator',
    ),
  };
}

final class const EdgeMachineJobArgsPropertiesUnionAsEdgeMachineCollectLogJobProperties(
  final EdgeMachineCollectLogJobProperties value,
) extends EdgeMachineJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'CollectLog', ...value.toMap()};
}

final class const EdgeMachineJobArgsPropertiesUnionAsDownloadOsJobProperties(
  final DownloadOsJobProperties value,
) extends EdgeMachineJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'DownloadOs', ...value.toMap()};
}

final class const EdgeMachineJobArgsPropertiesUnionAsProvisionOsJobProperties(
  final ProvisionOsJobProperties value,
) extends EdgeMachineJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'ProvisionOs', ...value.toMap()};
}

final class const EdgeMachineJobArgsPropertiesUnionAsEdgeMachineRemoteSupportJobProperties(
  final EdgeMachineRemoteSupportJobProperties value,
) extends EdgeMachineJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobType': 'RemoteSupport',
    ...value.toMap(),
  };
}
