// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Variant2({
  required final pulumi.Input<String> discriminantKind,
  final pulumi.Input<String?>? extra,
  final pulumi.Input<String?>? payload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discriminantKind': discriminantKind,
      'extra': ?extra,
      'payload': ?payload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discriminantKind: pulumi.decodeInput(map['discriminantKind'], pulumi.decodeString),
      extra: pulumi.decodeOptionalInput(map['extra'], pulumi.decodeString),
      payload: pulumi.decodeOptionalInput(map['payload'], pulumi.decodeString),
    );
  }
}
