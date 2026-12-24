// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetActionGatewayEndpointInsight({
  /// Whether the endpoint's logs are sent to Insights. Your team can require this to be on.
  required final pulumi.Input<bool> logs,

  /// Whether the endpoint's metrics are sent to Insights
  required final pulumi.Input<bool> metrics,

  /// Whether the endpoint's traces are sent to Insights
  required final pulumi.Input<bool> traces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': logs,
      'metrics': metrics,
      'traces': traces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeInput(map['logs'], pulumi.decodeBool),
      metrics: pulumi.decodeInput(map['metrics'], pulumi.decodeBool),
      traces: pulumi.decodeInput(map['traces'], pulumi.decodeBool),
    );
  }
}
