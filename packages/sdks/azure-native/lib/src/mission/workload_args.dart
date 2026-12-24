// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mission_workload_args_doc}
/// The set of arguments for Workload.
/// {@endtemplate}
/// {@macro pulumi_mission_workload_args_doc}
class const WorkloadArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// List of resource group ids.
  final pulumi.Input<List<String>?>? resourceGroupCollection,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the enclaveResource Resource
  required final pulumi.Input<String> virtualEnclaveName,

  /// The name of the workloadResource Resource
  final pulumi.Input<String?>? workloadName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupCollection': ?resourceGroupCollection,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'virtualEnclaveName': virtualEnclaveName,
      'workloadName': ?workloadName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupCollection: pulumi.decodeOptionalInput(
        map['resourceGroupCollection'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      virtualEnclaveName: pulumi.decodeInput(
        map['virtualEnclaveName'],
        pulumi.decodeString,
      ),
      workloadName: pulumi.decodeOptionalInput(
        map['workloadName'],
        pulumi.decodeString,
      ),
    );
  }
}
