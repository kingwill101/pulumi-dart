// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LogDeliveryConfigurationLogConfigurationFirehoseConfiguration({
  /// The ARN of the Kinesis Data Firehose delivery stream to which the logs should be delivered.
  final pulumi.Input<String?>? streamArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'streamArn': ?streamArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      streamArn: pulumi.decodeOptionalInput(
        map['streamArn'],
        pulumi.decodeString,
      ),
    );
  }
}
