// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerOpenXJsonSerDe({
  /// When set to true, which is the default, Kinesis Data Firehose converts JSON keys to lowercase before deserializing them.
  final pulumi.Input<bool?>? caseInsensitive,

  /// Map of column names to JSON keys that aren't identical to the column names. This is useful when the JSON contains keys that are Hive keywords. For example, timestamp is a Hive keyword. If you have a JSON key named timestamp, set this parameter to `{ ts = "timestamp" }` to map this key to a column named ts.
  final pulumi.Input<Map<String, String>?>? columnToJsonKeyMappings,

  /// When set to `true`, specifies that the names of the keys include dots and that you want Kinesis Data Firehose to replace them with underscores. This is useful because Apache Hive does not allow dots in column names. For example, if the JSON contains a key whose name is "a.b", you can define the column name to be "aB" when using this option. Defaults to `false`.
  final pulumi.Input<bool?>? convertDotsInJsonKeysToUnderscores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseInsensitive': ?caseInsensitive,
      'columnToJsonKeyMappings': ?columnToJsonKeyMappings,
      'convertDotsInJsonKeysToUnderscores': ?convertDotsInJsonKeysToUnderscores,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseInsensitive: pulumi.decodeOptionalInput(
        map['caseInsensitive'],
        pulumi.decodeBool,
      ),
      columnToJsonKeyMappings: pulumi.decodeOptionalInput(
        map['columnToJsonKeyMappings'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      convertDotsInJsonKeysToUnderscores: pulumi.decodeOptionalInput(
        map['convertDotsInJsonKeysToUnderscores'],
        pulumi.decodeBool,
      ),
    );
  }
}
