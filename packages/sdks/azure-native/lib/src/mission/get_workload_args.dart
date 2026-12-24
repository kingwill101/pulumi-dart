// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_get_workload_args_doc}
/// Arguments for getWorkload.
/// {@endtemplate}
/// {@macro pulumi_mission_get_workload_args_doc}
class const GetWorkloadArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the enclaveResource Resource
  required final pulumi.Input<String> virtualEnclaveName,

  /// The name of the workloadResource Resource
  required final pulumi.Input<String> workloadName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'virtualEnclaveName': virtualEnclaveName,
      'workloadName': workloadName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualEnclaveName: pulumi.decodeInput(
        map['virtualEnclaveName'],
        pulumi.decodeString,
      ),
      workloadName: pulumi.decodeInput(
        map['workloadName'],
        pulumi.decodeString,
      ),
    );
  }
}
