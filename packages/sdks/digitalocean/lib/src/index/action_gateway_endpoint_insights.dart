// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ActionGatewayEndpointInsights({
  /// Whether the endpoint's logs are sent to Insights. Your team can require this to be on for every endpoint; turning it off is then refused.
  final pulumi.Input<bool?>? logs,

  /// Whether the endpoint's metrics are sent to Insights.
  final pulumi.Input<bool?>? metrics,

  /// Whether the endpoint's traces are sent to Insights.
  ///
  /// Each signal is optional and computed, so an omitted signal keeps the value the
  /// endpoint already stores instead of resetting it.
  final pulumi.Input<bool?>? traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?logs,
      'metrics': ?metrics,
      'traces': ?traces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalInput(map['logs'], pulumi.decodeBool),
      metrics: pulumi.decodeOptionalInput(map['metrics'], pulumi.decodeBool),
      traces: pulumi.decodeOptionalInput(map['traces'], pulumi.decodeBool),
    );
  }
}
