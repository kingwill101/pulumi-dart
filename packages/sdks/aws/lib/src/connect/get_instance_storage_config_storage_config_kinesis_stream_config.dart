// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceStorageConfigStorageConfigKinesisStreamConfig({
  /// ARN of the data stream.
  required final pulumi.Input<String> streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamArn': streamArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamArn: pulumi.decodeInput(map['streamArn'], pulumi.decodeString),
    );
  }
}
