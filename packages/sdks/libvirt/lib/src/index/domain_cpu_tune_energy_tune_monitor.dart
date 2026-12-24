// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneEnergyTuneMonitor({
  required final pulumi.Input<String> vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vcpus': vcpus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(vcpus: pulumi.decodeInput(map['vcpus'], pulumi.decodeString));
  }
}
