// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceTypeInstanceDisk({
  required final pulumi.Input<int> count,
  required final pulumi.Input<int> size,
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'size': size, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
