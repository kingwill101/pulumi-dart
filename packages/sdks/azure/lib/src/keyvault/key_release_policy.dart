// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyReleasePolicy({
  /// Whether this policy is immutable. Defaults to `false`.
  ///
  /// &gt; **Note:** When `immutable` is set to `true`, changing either `immutable` or `json` will force a new resource to be created.
  final pulumi.Input<bool?>? immutable,

  /// The policy contents in JSON format.
  required final pulumi.Input<String> json,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'immutable': ?immutable, 'json': json};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immutable: pulumi.decodeOptionalInput(
        map['immutable'],
        pulumi.decodeBool,
      ),
      json: pulumi.decodeInput(map['json'], pulumi.decodeString),
    );
  }
}
