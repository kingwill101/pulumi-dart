// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] This message specifies a header location to extract JWT token. This message specifies a header location to extract JWT token.
class const JwtHeader({
  /// The HTTP header name.
  final pulumi.Input<String?>? name,

  /// The value prefix. The value format is "value_prefix" For example, for "Authorization: Bearer ", value_prefix="Bearer " with a space at the end.
  final pulumi.Input<String?>? valuePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'valuePrefix': ?valuePrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      valuePrefix: pulumi.decodeOptionalInput(
        map['valuePrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
