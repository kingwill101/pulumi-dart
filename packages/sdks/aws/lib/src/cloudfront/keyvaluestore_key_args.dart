// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudfront_keyvaluestore_key_keyvaluestore_key_args_doc}
/// The set of arguments for KeyvaluestoreKey.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_keyvaluestore_key_keyvaluestore_key_args_doc}
class const KeyvaluestoreKeyArgs({
  /// Key to put.
  required final pulumi.Input<String> key,

  /// ARN of the Key Value Store.
  required final pulumi.Input<String> keyValueStoreArn,

  /// Value to put.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'keyValueStoreArn': keyValueStoreArn,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      keyValueStoreArn: pulumi.decodeInput(
        map['keyValueStoreArn'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
