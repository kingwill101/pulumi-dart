// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RouteResponse resources.
class const RouteResponseState({
  /// API identifier.
  final pulumi.Input<String?>? apiId,

  /// [Model selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-model-selection-expressions) for the route response.
  final pulumi.Input<String?>? modelSelectionExpression,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Response models for the route response.
  final pulumi.Input<Map<String, String>?>? responseModels,

  /// Identifier of the `aws.apigatewayv2.Route`.
  final pulumi.Input<String?>? routeId,

  /// Route response key.
  final pulumi.Input<String?>? routeResponseKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'modelSelectionExpression': ?modelSelectionExpression,
      'region': ?region,
      'responseModels': ?responseModels,
      'routeId': ?routeId,
      'routeResponseKey': ?routeResponseKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      modelSelectionExpression: pulumi.decodeOptionalInput(
        map['modelSelectionExpression'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      responseModels: pulumi.decodeOptionalInput(
        map['responseModels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      routeId: pulumi.decodeOptionalInput(map['routeId'], pulumi.decodeString),
      routeResponseKey: pulumi.decodeOptionalInput(
        map['routeResponseKey'],
        pulumi.decodeString,
      ),
    );
  }
}
