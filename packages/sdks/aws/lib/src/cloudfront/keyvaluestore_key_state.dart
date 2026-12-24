// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering KeyvaluestoreKey resources.
class const KeyvaluestoreKeyState({
  /// Key to put.
  final pulumi.Input<String?>? key,

  /// ARN of the Key Value Store.
  final pulumi.Input<String?>? keyValueStoreArn,

  /// Total size of the Key Value Store in bytes.
  final pulumi.Input<int?>? totalSizeInBytes,

  /// Value to put.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': ?key,
      'keyValueStoreArn': ?keyValueStoreArn,
      'totalSizeInBytes': ?totalSizeInBytes,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      keyValueStoreArn: pulumi.decodeOptionalInput(
        map['keyValueStoreArn'],
        pulumi.decodeString,
      ),
      totalSizeInBytes: pulumi.decodeOptionalInput(
        map['totalSizeInBytes'],
        pulumi.decodeInt,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
