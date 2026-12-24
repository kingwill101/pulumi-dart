// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_gkeonprem_v1_get_vmware_cluster_args_doc}
/// Arguments for getVmwareCluster.
/// {@endtemplate}
/// {@macro pulumi_gkeonprem_v1_get_vmware_cluster_args_doc}
class const GetVmwareClusterArgs({
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  final pulumi.Input<String?>? view,
  required final pulumi.Input<String> vmwareClusterId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'view': ?view,
      'vmwareClusterId': vmwareClusterId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      view: pulumi.decodeOptionalInput(map['view'], pulumi.decodeString),
      vmwareClusterId: pulumi.decodeInput(
        map['vmwareClusterId'],
        pulumi.decodeString,
      ),
    );
  }
}
