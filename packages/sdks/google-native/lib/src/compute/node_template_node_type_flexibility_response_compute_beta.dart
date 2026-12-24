// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeTemplateNodeTypeFlexibilityResponseComputeBeta({
  required final pulumi.Input<String> cpus,
  required final pulumi.Input<String> localSsd,
  required final pulumi.Input<String> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpus': cpus,
      'localSsd': localSsd,
      'memory': memory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpus: pulumi.decodeInput(map['cpus'], pulumi.decodeString),
      localSsd: pulumi.decodeInput(map['localSsd'], pulumi.decodeString),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
    );
  }
}
