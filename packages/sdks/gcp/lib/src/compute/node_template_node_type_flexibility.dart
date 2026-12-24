// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeTemplateNodeTypeFlexibility({
  /// Number of virtual CPUs to use.
  final pulumi.Input<String?>? cpus,

  /// (Output)
  /// Use local SSD
  final pulumi.Input<String?>? localSsd,

  /// Physical memory available to the node, defined in MB.
  final pulumi.Input<String?>? memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpus': ?cpus,
      'localSsd': ?localSsd,
      'memory': ?memory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpus: pulumi.decodeOptionalInput(map['cpus'], pulumi.decodeString),
      localSsd: pulumi.decodeOptionalInput(
        map['localSsd'],
        pulumi.decodeString,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
    );
  }
}
