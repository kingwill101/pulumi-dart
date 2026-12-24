// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketObjectContextsCustom({
  /// The time when context was first added to the storage object in RFC 3399 format.
  final pulumi.Input<String?>? createTime,

  /// An individual object context. Context keys and their corresponding values must start with an alphanumeric character.
  required final pulumi.Input<String> key,

  /// The time when context was last updated in RFC 3399 format.
  ///
  /// &lt;a name&gt;
  final pulumi.Input<String?>? updateTime,

  /// The value associated with this context. This field holds the primary information for the given context key.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'key': key,
      'updateTime': ?updateTime,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
