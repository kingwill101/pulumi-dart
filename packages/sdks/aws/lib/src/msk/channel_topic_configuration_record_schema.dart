// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelTopicConfigurationRecordSchema({
  /// ARN of the AWS Glue Schema Registry schema used to validate records for the destination Apache Iceberg table.
  required final pulumi.Input<String> gsrArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gsrArn': gsrArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(gsrArn: pulumi.decodeInput(map['gsrArn'], pulumi.decodeString));
  }
}
