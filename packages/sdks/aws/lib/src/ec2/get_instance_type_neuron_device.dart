// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceTypeNeuronDevice({
  required final pulumi.Input<int> coreCount,
  required final pulumi.Input<int> coreVersion,
  required final pulumi.Input<int> count,

  /// Size of the instance memory, in MiB.
  required final pulumi.Input<int> memorySize,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreCount': coreCount,
      'coreVersion': coreVersion,
      'count': count,
      'memorySize': memorySize,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreCount: pulumi.decodeInput(map['coreCount'], pulumi.decodeInt),
      coreVersion: pulumi.decodeInput(map['coreVersion'], pulumi.decodeInt),
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      memorySize: pulumi.decodeInput(map['memorySize'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
