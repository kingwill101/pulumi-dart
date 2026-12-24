// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Storage account keys creation time.
class const KeyCreationTimeResponse({
  final pulumi.Input<String?>? key1,
  final pulumi.Input<String?>? key2,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'key1': ?key1, 'key2': ?key2};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key1: pulumi.decodeOptionalInput(map['key1'], pulumi.decodeString),
      key2: pulumi.decodeOptionalInput(map['key2'], pulumi.decodeString),
    );
  }
}
