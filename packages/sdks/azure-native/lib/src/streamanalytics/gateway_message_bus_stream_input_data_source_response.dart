// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a blob input data source that contains stream data.
class const GatewayMessageBusStreamInputDataSourceResponse({
  /// The name of the Service Bus topic.
  final pulumi.Input<String?>? topic,

  /// Indicates the type of input data source containing stream data. Required on PUT (CreateOrReplace) requests.
  /// Expected value is 'GatewayMessageBus'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topic': ?topic, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
