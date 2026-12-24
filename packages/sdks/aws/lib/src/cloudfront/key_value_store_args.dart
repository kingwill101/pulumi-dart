// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_value_store_timeouts.dart';

/// {@template pulumi_cloudfront_key_value_store_key_value_store_args_doc}
/// The set of arguments for KeyValueStore.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_key_value_store_key_value_store_args_doc}
class const KeyValueStoreArgs({
  /// Comment.
  final pulumi.Input<String?>? comment,

  /// Unique name for your CloudFront KeyValueStore.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<KeyValueStoreTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'name': ?name,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            KeyValueStoreTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        KeyValueStoreTimeouts.fromMap,
      ),
    );
  }
}
