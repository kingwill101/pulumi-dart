// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorLogDeliveryWorkerLogDeliveryFirehose({
  /// Name of the Kinesis Data Firehose delivery stream that is the destination for log delivery.
  final pulumi.Input<String?>? deliveryStream,

  /// Whether connector logs get delivered to Amazon Kinesis Data Firehose.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryStream': ?deliveryStream,
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryStream: pulumi.decodeOptionalInput(
        map['deliveryStream'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
