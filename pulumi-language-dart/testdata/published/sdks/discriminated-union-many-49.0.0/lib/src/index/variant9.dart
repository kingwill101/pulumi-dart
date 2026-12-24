// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Variant9({
  required final pulumi.Input<String> discriminantKind,
  final pulumi.Input<bool?>? flag,
  final pulumi.Input<String?>? payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discriminantKind': discriminantKind,
      'flag': ?flag,
      'payload': ?payload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discriminantKind: pulumi.decodeInput(map['discriminantKind'], pulumi.decodeString),
      flag: pulumi.decodeOptionalInput(map['flag'], pulumi.decodeBool),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
    );
  }
}
