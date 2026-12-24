// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamKinesisConfiguration({
  /// Whether to allow QLDB to publish multiple data records in a single Kinesis Data Streams record, increasing the number of records sent per API call. Default: `true`.
  final pulumi.Input<bool?>? aggregationEnabled,

  /// ARN of the Kinesis Data Streams resource.
  required final pulumi.Input<String> streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationEnabled': ?aggregationEnabled,
      'streamArn': streamArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationEnabled: pulumi.decodeOptionalInput(
        map['aggregationEnabled'],
        pulumi.decodeBool,
      ),
      streamArn: pulumi.decodeInput(map['streamArn'], pulumi.decodeString),
    );
  }
}
