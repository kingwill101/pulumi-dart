// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoggingConfigurationDestinationConfigurationFirehose({
  /// Name of the Amazon Kinesis Firehose delivery stream where chat activity will be logged.
  required final pulumi.Input<String> deliveryStreamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deliveryStreamName': deliveryStreamName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStreamName: pulumi.decodeInput(
        map['deliveryStreamName'],
        pulumi.decodeString,
      ),
    );
  }
}
