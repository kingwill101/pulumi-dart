import 'package:pulumi/pulumi.dart' as pulumi;

import 'hci_collect_log_job_properties.dart';
import 'hci_remote_support_job_properties.dart';

/// {@template pulumi_azurestackhci_hci_edge_device_job_args_doc}
/// The set of arguments for HciEdgeDeviceJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_hci_edge_device_job_args_doc}
class const HciEdgeDeviceJobArgs({
  /// The name of the EdgeDevice
  required final pulumi.Input<String> edgeDeviceName,

  /// Name of EdgeDevice Job
  final pulumi.Input<String?>? jobsName,

  /// Edge device kind.
  /// Expected value is 'HCI'.
  required final pulumi.Input<String> kind,

  /// HCI Edge device job properties
  required final pulumi.Input<dynamic> properties,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  /// Typed view of [properties].
  pulumi.Output<HciEdgeDeviceJobArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<HciEdgeDeviceJobArgsPropertiesUnion>(
        properties,
        HciEdgeDeviceJobArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeDeviceName': edgeDeviceName,
      'jobsName': ?jobsName,
      'kind': kind,
      'properties': properties,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeDeviceName: pulumi.decodeInput(
        map['edgeDeviceName'],
        pulumi.decodeString,
      ),
      jobsName: pulumi.decodeOptionalInput(
        map['jobsName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'jobType' wire property.
sealed class HciEdgeDeviceJobArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HciEdgeDeviceJobArgsPropertiesUnion item => item,
    HciCollectLogJobProperties item =>
      HciEdgeDeviceJobArgsPropertiesUnionAsHciCollectLogJobProperties(item),
    HciRemoteSupportJobProperties item =>
      HciEdgeDeviceJobArgsPropertiesUnionAsHciRemoteSupportJobProperties(item),
    Map map => pulumi.decodeObject(
      map,
      HciEdgeDeviceJobArgsPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HciEdgeDeviceJobArgsPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['jobType']) {
    'CollectLog' =>
      HciEdgeDeviceJobArgsPropertiesUnionAsHciCollectLogJobProperties(
        HciCollectLogJobProperties.fromMap(map),
      ),
    'RemoteSupport' =>
      HciEdgeDeviceJobArgsPropertiesUnionAsHciRemoteSupportJobProperties(
        HciRemoteSupportJobProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HciEdgeDeviceJobArgsPropertiesUnion discriminator',
    ),
  };
}

final class const HciEdgeDeviceJobArgsPropertiesUnionAsHciCollectLogJobProperties(
  final HciCollectLogJobProperties value,
) extends HciEdgeDeviceJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'jobType': 'CollectLog', ...value.toMap()};
}

final class const HciEdgeDeviceJobArgsPropertiesUnionAsHciRemoteSupportJobProperties(
  final HciRemoteSupportJobProperties value,
) extends HciEdgeDeviceJobArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'jobType': 'RemoteSupport',
    ...value.toMap(),
  };
}
