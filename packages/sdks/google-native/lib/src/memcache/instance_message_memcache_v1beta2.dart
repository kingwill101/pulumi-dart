// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_message_code_memcache_v1beta2.dart';

class const InstanceMessageMemcacheV1beta2({
  /// A code that correspond to one type of user-facing message.
  final pulumi.Input<InstanceMessageCodeMemcacheV1beta2?>? code,

  /// Message on memcached instance which will be exposed to users.
  final pulumi.Input<String?>? message,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceMessageCodeMemcacheV1beta2,
            String
          >(code, (value) => value.wireValue),
      'message': ?message,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeEnumOptionalInput(
        map['code'],
        InstanceMessageCodeMemcacheV1beta2.fromValue,
      ),
      message: pulumi.decodeOptionalInput(map['message'], pulumi.decodeString),
    );
  }
}
