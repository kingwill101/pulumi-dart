// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_message_code.dart';

class const InstanceMessage({
  /// A code that correspond to one type of user-facing message.
  final pulumi.Input<InstanceMessageCode?>? code,

  /// Message on memcached instance which will be exposed to users.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': ?pulumi.Input.mapOptionalInputValue<InstanceMessageCode, String>(
        code,
        (value) => value.wireValue,
      ),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeEnumOptionalInput(
        map['code'],
        InstanceMessageCode.fromValue,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
