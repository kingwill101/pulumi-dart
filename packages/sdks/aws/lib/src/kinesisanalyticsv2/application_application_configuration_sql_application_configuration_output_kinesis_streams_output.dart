// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationSqlApplicationConfigurationOutputKinesisStreamsOutput({
  /// ARN of the destination Kinesis data stream to write to.
  required final pulumi.Input<String> resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceArn': resourceArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
    );
  }
}
