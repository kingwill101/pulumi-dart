// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelTopicConfigurationRecordConverter({
  /// Deserialization format applied to Apache Kafka record values. Valid values are `BYTE_ARRAY`, `STRING`, `JSON`, and `JSON_SCHEMA_GSR`. The `icebergDestination` accepts only `JSON` or `JSON_SCHEMA_GSR`; the `s3Destination` accepts `BYTE_ARRAY`, `STRING`, or `JSON`.
  required final pulumi.Input<String> valueConverter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'valueConverter': valueConverter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      valueConverter: pulumi.decodeInput(
        map['valueConverter'],
        pulumi.decodeString,
      ),
    );
  }
}
