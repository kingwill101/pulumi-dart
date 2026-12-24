// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeTemplateNodeTypeFlexibilityComputeBeta({
  final pulumi.Input<String?>? cpus,
  final pulumi.Input<String?>? localSsd,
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
