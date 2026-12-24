// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiGatewayDynamicRoutingRouteElementProperties({
  final pulumi.Input<String?>? aiGatewayDynamicRoutingProvider,
  final pulumi.Input<String?>? conditions,
  final pulumi.Input<String?>? key,
  final pulumi.Input<double?>? limit,

  /// Available values: "count", "cost".
  final pulumi.Input<String?>? limitType,
  final pulumi.Input<String?>? model,
  final pulumi.Input<double?>? retries,
  final pulumi.Input<double?>? timeout,
  final pulumi.Input<double?>? window,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiGatewayDynamicRoutingProvider': ?aiGatewayDynamicRoutingProvider,
      'conditions': ?conditions,
      'key': ?key,
      'limit': ?limit,
      'limitType': ?limitType,
      'model': ?model,
      'retries': ?retries,
      'timeout': ?timeout,
      'window': ?window,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiGatewayDynamicRoutingProvider: pulumi.decodeOptionalInput(
        map['aiGatewayDynamicRoutingProvider'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeNumber),
      limitType: pulumi.decodeOptionalInput(
        map['limitType'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeNumber),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeNumber),
      window: pulumi.decodeOptionalInput(map['window'], pulumi.decodeNumber),
    );
  }
}
