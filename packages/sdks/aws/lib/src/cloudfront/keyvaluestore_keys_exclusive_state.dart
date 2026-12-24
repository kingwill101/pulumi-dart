// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'keyvaluestore_keys_exclusive_resource_key_value_pair.dart';

/// Input properties used for looking up and filtering KeyvaluestoreKeysExclusive resources.
class const KeyvaluestoreKeysExclusiveState({
  /// ARN of the Key Value Store.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? keyValueStoreArn,

  /// Maximum resource key values pairs that will update in a single API request. AWS has a default quota of 50 keys or a 3 MB payload, whichever is reached first. Defaults to `50`.
  final pulumi.Input<int?>? maxBatchSize,

  /// A list of all resource key value pairs associated with the KeyValueStore.
  /// See `resourceKeyValuePair` below.
  final pulumi.Input<List<KeyvaluestoreKeysExclusiveResourceKeyValuePair>?>?
  resourceKeyValuePairs,

  /// Total size of the Key Value Store in bytes.
  final pulumi.Input<int?>? totalSizeInBytes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyValueStoreArn': ?keyValueStoreArn,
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
      'totalSizeInBytes': ?totalSizeInBytes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyValueStoreArn: pulumi.decodeOptionalInput(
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
      totalSizeInBytes: pulumi.decodeOptionalInput(
        map['totalSizeInBytes'],
        pulumi.decodeInt,
      ),
    );
  }
}
