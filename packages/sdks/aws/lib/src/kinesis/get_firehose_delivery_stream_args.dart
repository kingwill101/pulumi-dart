// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kinesis_get_firehose_delivery_stream_get_firehose_delivery_stream_args_doc}
/// Arguments for getFirehoseDeliveryStream.
/// {@endtemplate}
/// {@macro pulumi_kinesis_get_firehose_delivery_stream_get_firehose_delivery_stream_args_doc}
class const GetFirehoseDeliveryStreamArgs({
  /// Name of the Kinesis Firehose Delivery Stream.
  required final pulumi.Input<String> name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
