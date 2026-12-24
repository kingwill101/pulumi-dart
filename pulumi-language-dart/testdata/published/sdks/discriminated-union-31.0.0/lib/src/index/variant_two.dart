// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VariantTwo({
  required final pulumi.Input<String> discriminantKind,
  final pulumi.Input<String?>? field2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'discriminantKind': discriminantKind,
      'field2': ?field2,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discriminantKind: pulumi.decodeInput(map['discriminantKind'], pulumi.decodeString),
      field2: pulumi.decodeOptionalInput(map['field2'], pulumi.decodeString),
    );
  }
}
