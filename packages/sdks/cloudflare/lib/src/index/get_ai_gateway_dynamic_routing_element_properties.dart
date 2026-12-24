// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiGatewayDynamicRoutingElementProperties({
  required final pulumi.Input<String> aiGatewayDynamicRoutingProvider,
  required final pulumi.Input<String> conditions,
  required final pulumi.Input<String> key,
  required final pulumi.Input<double> limit,

  /// Available values: "count", "cost".
  required final pulumi.Input<String> limitType,
  required final pulumi.Input<String> model,
  required final pulumi.Input<double> retries,
  required final pulumi.Input<double> timeout,
  required final pulumi.Input<double> window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiGatewayDynamicRoutingProvider': aiGatewayDynamicRoutingProvider,
      'conditions': conditions,
      'key': key,
      'limit': limit,
      'limitType': limitType,
      'model': model,
      'retries': retries,
      'timeout': timeout,
      'window': window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiGatewayDynamicRoutingProvider: pulumi.decodeInput(
        map['aiGatewayDynamicRoutingProvider'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeInput(map['conditions'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeNumber),
      limitType: pulumi.decodeInput(map['limitType'], pulumi.decodeString),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      retries: pulumi.decodeInput(map['retries'], pulumi.decodeNumber),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeNumber),
      window: pulumi.decodeInput(map['window'], pulumi.decodeNumber),
    );
  }
}
