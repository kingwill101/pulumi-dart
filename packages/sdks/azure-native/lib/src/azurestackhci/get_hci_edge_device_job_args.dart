// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_hci_edge_device_job_args_doc}
/// Arguments for getHciEdgeDeviceJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_hci_edge_device_job_args_doc}
class const GetHciEdgeDeviceJobArgs({
  /// The name of the EdgeDevice
  required final pulumi.Input<String> edgeDeviceName,

  /// Name of EdgeDevice Job
  required final pulumi.Input<String> jobsName,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeDeviceName': edgeDeviceName,
      'jobsName': jobsName,
      'resourceUri': resourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeDeviceName: pulumi.decodeInput(
        map['edgeDeviceName'],
        pulumi.decodeString,
      ),
      jobsName: pulumi.decodeInput(map['jobsName'], pulumi.decodeString),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
    );
  }
}
