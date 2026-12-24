// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VariantOne({
  required final pulumi.Input<String> discriminantKind,
  final pulumi.Input<String?>? field1,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discriminantKind': discriminantKind,
      'field1': ?field1,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discriminantKind: pulumi.decodeInput(map['discriminantKind'], pulumi.decodeString),
      field1: pulumi.decodeOptionalInput(map['field1'], pulumi.decodeString),
    );
  }
}
