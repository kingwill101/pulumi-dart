// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Deprecated] This message specifies a header location to extract JWT token. This message specifies a header location to extract JWT token.
class const JwtHeaderResponse({
  /// The HTTP header name.
  required final pulumi.Input<String> name,

  /// The value prefix. The value format is "value_prefix" For example, for "Authorization: Bearer ", value_prefix="Bearer " with a space at the end.
  required final pulumi.Input<String> valuePrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'valuePrefix': valuePrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      valuePrefix: pulumi.decodeInput(map['valuePrefix'], pulumi.decodeString),
    );
  }
}
