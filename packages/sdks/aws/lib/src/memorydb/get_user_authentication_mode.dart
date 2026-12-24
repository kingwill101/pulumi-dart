// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserAuthenticationMode({
  /// Number of passwords belonging to the user if `type` is set to `password`.
  required final pulumi.Input<int> passwordCount,

  /// Type of authentication configured.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'passwordCount': passwordCount, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      passwordCount: pulumi.decodeInput(map['passwordCount'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
