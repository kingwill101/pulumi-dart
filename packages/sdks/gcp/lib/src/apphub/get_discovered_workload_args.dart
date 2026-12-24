// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apphub_get_discovered_workload_get_discovered_workload_args_doc}
/// Arguments for getDiscoveredWorkload.
/// {@endtemplate}
/// {@macro pulumi_apphub_get_discovered_workload_get_discovered_workload_args_doc}
class const GetDiscoveredWorkloadArgs({
  /// The location of the discovered workload.
  required final pulumi.Input<String> location,

  /// The host project of the discovered workload.
  final pulumi.Input<String?>? project,

  /// The uri of the workload (instance group managed by the Instance Group Manager). Example: "//compute.googleapis.com/projects/1/regions/us-east1/instanceGroups/id1"
  required final pulumi.Input<String> workloadUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'workloadUri': workloadUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workloadUri: pulumi.decodeInput(map['workloadUri'], pulumi.decodeString),
    );
  }
}
