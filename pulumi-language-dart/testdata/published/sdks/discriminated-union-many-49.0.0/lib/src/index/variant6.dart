// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Variant6({
  final pulumi.Input<int?>? code,
  required final pulumi.Input<String> discriminantKind,
  final pulumi.Input<String?>? payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?code,
      'discriminantKind': discriminantKind,
      'payload': ?payload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalInput(map['code'], pulumi.decodeInt),
      discriminantKind: pulumi.decodeInput(map['discriminantKind'], pulumi.decodeString),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
    );
  }
}
