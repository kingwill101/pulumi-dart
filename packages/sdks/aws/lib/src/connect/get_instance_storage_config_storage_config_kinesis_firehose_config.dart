// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceStorageConfigStorageConfigKinesisFirehoseConfig({
  /// ARN of the delivery stream.
  required final pulumi.Input<String> firehoseArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'firehoseArn': firehoseArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firehoseArn: pulumi.decodeInput(map['firehoseArn'], pulumi.decodeString),
    );
  }
}
