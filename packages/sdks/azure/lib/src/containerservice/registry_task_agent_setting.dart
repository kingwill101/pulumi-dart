// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskAgentSetting({
  /// The number of cores required for the Container Registry Task. Possible value is `2`.
  required final pulumi.Input<int> cpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeInt));
  }
}
