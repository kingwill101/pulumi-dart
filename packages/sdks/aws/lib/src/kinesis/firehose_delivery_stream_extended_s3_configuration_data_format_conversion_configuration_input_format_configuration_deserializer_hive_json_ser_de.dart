// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerHiveJsonSerDe({
  /// List of how you want Kinesis Data Firehose to parse the date and time stamps that may be present in your input data JSON. To specify these format strings, follow the pattern syntax of JodaTime's DateTimeFormat format strings. For more information, see [Class DateTimeFormat](https://www.joda.org/joda-time/apidocs/org/joda/time/format/DateTimeFormat.html). You can also use the special value millis to parse time stamps in epoch milliseconds. If you don't specify a format, Kinesis Data Firehose uses java.sql.Timestamp::valueOf by default.
  final pulumi.Input<List<String>?>? timestampFormats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'timestampFormats': ?timestampFormats};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timestampFormats: pulumi.decodeOptionalInput(
        map['timestampFormats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
