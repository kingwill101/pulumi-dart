// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Material({
  final pulumi.Input<Map<String, String>?>? digest,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digest': ?digest, 'uri': ?uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
