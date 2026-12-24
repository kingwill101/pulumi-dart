// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Variant8({
  required final pulumi.Input<String> discriminantKind,
  final pulumi.Input<String?>? payload,
  final pulumi.Input<int?>? size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discriminantKind': discriminantKind,
      'payload': ?payload,
      'size': ?size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discriminantKind: pulumi.decodeInput(map['discriminantKind'], pulumi.decodeString),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
    );
  }
}
