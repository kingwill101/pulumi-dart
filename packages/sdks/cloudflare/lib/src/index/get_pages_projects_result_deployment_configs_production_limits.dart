// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultDeploymentConfigsProductionLimits({
  /// CPU time limit in milliseconds.
  required final pulumi.Input<int> cpuMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuMs': cpuMs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cpuMs: pulumi.decodeInput(map['cpuMs'], pulumi.decodeInt));
  }
}
