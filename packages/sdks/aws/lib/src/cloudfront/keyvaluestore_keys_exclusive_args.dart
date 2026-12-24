// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keyvaluestore_keys_exclusive_resource_key_value_pair.dart';

/// {@template pulumi_cloudfront_keyvaluestore_keys_exclusive_keyvaluestore_keys_exclusive_args_doc}
/// The set of arguments for KeyvaluestoreKeysExclusive.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_keyvaluestore_keys_exclusive_keyvaluestore_keys_exclusive_args_doc}
class const KeyvaluestoreKeysExclusiveArgs({
  /// ARN of the Key Value Store.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> keyValueStoreArn,

  /// Maximum resource key values pairs that will update in a single API request. AWS has a default quota of 50 keys or a 3 MB payload, whichever is reached first. Defaults to `50`.
  final pulumi.Input<int?>? maxBatchSize,

  /// A list of all resource key value pairs associated with the KeyValueStore.
  /// See `resourceKeyValuePair` below.
  final pulumi.Input<List<KeyvaluestoreKeysExclusiveResourceKeyValuePair>?>?
  resourceKeyValuePairs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyValueStoreArn': keyValueStoreArn,
      'maxBatchSize': ?maxBatchSize,
      'resourceKeyValuePairs':
          ?pulumi.Input.mapOptionalInputValue<
            List<KeyvaluestoreKeysExclusiveResourceKeyValuePair>,
            List<Map<String, dynamic>>
          >(
            resourceKeyValuePairs,
            (value) =>
                pulumi.Input.encodeList<
                  KeyvaluestoreKeysExclusiveResourceKeyValuePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyValueStoreArn: pulumi.decodeInput(
        map['keyValueStoreArn'],
        pulumi.decodeString,
      ),
      maxBatchSize: pulumi.decodeOptionalInput(
        map['maxBatchSize'],
        pulumi.decodeInt,
      ),
      resourceKeyValuePairs: pulumi.decodeOptionalInput(
        map['resourceKeyValuePairs'],
        (value) => pulumi.decodeObjectList(
          value,
          KeyvaluestoreKeysExclusiveResourceKeyValuePair.fromMap,
        ),
      ),
    );
  }
}
