// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterOrchestratorSlurmLoginNodesInstance({
  /// Name of the VM instance, in the format
  /// 'projects/{project}/zones/{zone}/instances/{instance}'.
  final pulumi.Input<String?>? instance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': ?instance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
    );
  }
}
