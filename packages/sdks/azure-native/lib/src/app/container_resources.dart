// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Container App container resource requirements.
class const ContainerResources({
  /// Required CPU in cores, e.g. 0.5
  final pulumi.Input<double?>? cpu,

  /// Required GPU in cores for GPU based app, e.g. 1.0
  final pulumi.Input<double?>? gpu,

  /// Required memory, e.g. "250Mb"
  final pulumi.Input<String?>? memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': ?cpu, 'gpu': ?gpu, 'memory': ?memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      gpu: pulumi.decodeOptionalInput(map['gpu'], pulumi.decodeNumber),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
    );
  }
}
