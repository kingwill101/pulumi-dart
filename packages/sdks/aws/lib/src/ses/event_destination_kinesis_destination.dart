// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventDestinationKinesisDestination({
  /// ARN of the role that has permissions to access the Kinesis Stream
  required final pulumi.Input<String> roleArn,

  /// ARN of the Kinesis Stream
  required final pulumi.Input<String> streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'roleArn': roleArn, 'streamArn': streamArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      streamArn: pulumi.decodeInput(map['streamArn'], pulumi.decodeString),
    );
  }
}
