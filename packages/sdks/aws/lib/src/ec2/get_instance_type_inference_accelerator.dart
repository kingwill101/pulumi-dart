// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceTypeInferenceAccelerator({
  required final pulumi.Input<int> count,
  required final pulumi.Input<String> manufacturer,

  /// Size of the instance memory, in MiB.
  required final pulumi.Input<int> memorySize,
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': count,
      'manufacturer': manufacturer,
      'memorySize': memorySize,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      manufacturer: pulumi.decodeInput(
        map['manufacturer'],
        pulumi.decodeString,
      ),
      memorySize: pulumi.decodeInput(map['memorySize'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
