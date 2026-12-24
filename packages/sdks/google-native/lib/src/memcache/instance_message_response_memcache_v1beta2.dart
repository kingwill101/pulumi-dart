// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceMessageResponseMemcacheV1beta2({
  /// A code that correspond to one type of user-facing message.
  required final pulumi.Input<String> code,

  /// Message on memcached instance which will be exposed to users.
  required final pulumi.Input<String> message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'message': message};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
    );
  }
}
