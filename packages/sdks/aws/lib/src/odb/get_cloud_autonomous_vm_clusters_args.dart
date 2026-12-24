// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_odb_get_cloud_autonomous_vm_clusters_get_cloud_autonomous_vm_clusters_args_doc}
/// Arguments for getCloudAutonomousVmClusters.
/// {@endtemplate}
/// {@macro pulumi_odb_get_cloud_autonomous_vm_clusters_get_cloud_autonomous_vm_clusters_args_doc}
class const GetCloudAutonomousVmClustersArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
