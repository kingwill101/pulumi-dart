// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_mq_get_broker_get_broker_args_doc}
/// Arguments for getBroker.
/// {@endtemplate}
/// {@macro pulumi_mq_get_broker_get_broker_args_doc}
class const GetBrokerArgs({
  /// Unique ID of the MQ broker.
  final pulumi.Input<String?>? brokerId,

  /// Unique name of the MQ broker.
  final pulumi.Input<String?>? brokerName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  /// &gt; **Note:** Either `brokerId` or `brokerName` must be specified.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the broker.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'brokerId': ?brokerId,
      'brokerName': ?brokerName,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      brokerId: pulumi.decodeOptionalInput(
        map['brokerId'],
        pulumi.decodeString,
      ),
      brokerName: pulumi.decodeOptionalInput(
        map['brokerName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
