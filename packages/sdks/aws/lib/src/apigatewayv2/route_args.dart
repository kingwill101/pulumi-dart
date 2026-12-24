// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_request_parameter.dart';

/// {@template pulumi_apigatewayv2_route_route_args_doc}
/// The set of arguments for Route.
/// {@endtemplate}
/// {@macro pulumi_apigatewayv2_route_route_args_doc}
class const RouteArgs({
  /// API identifier.
  required final pulumi.Input<String> apiId,

  /// Whether an API key is required for the route. Defaults to `false`. Supported only for WebSocket APIs.
  final pulumi.Input<bool?>? apiKeyRequired,

  /// Authorization scopes supported by this route. The scopes are used with a JWT authorizer to authorize the method invocation.
  final pulumi.Input<List<String>?>? authorizationScopes,

  /// Authorization type for the route. For WebSocket APIs, valid values are `NONE` for open access, `AWS_IAM` for using AWS IAM permissions, and `CUSTOM` for using a Lambda authorizer. For HTTP APIs, valid values are `NONE` for open access, `JWT` for using JSON Web Tokens, `AWS_IAM` for using AWS IAM permissions, and `CUSTOM` for using a Lambda authorizer. Defaults to `NONE`.
  final pulumi.Input<String?>? authorizationType,

  /// Identifier of the `aws.apigatewayv2.Authorizer` resource to be associated with this route.
  final pulumi.Input<String?>? authorizerId,

  /// [Model selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-model-selection-expressions) for the route. Supported only for WebSocket APIs.
  final pulumi.Input<String?>? modelSelectionExpression,

  /// Operation name for the route. Must be between 1 and 64 characters in length.
  final pulumi.Input<String?>? operationName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Request models for the route. Supported only for WebSocket APIs.
  final pulumi.Input<Map<String, String>?>? requestModels,

  /// Request parameters for the route. Supported only for WebSocket APIs. See `requestParameter` Block below.
  final pulumi.Input<List<RouteRequestParameter>?>? requestParameters,

  /// Route key for the route. For HTTP APIs, the route key can be either `$default`, or a combination of an HTTP method and resource path, for example, `GET /pets`.
  required final pulumi.Input<String> routeKey,

  /// [Route response selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-route-response-selection-expressions) for the route. Supported only for WebSocket APIs.
  final pulumi.Input<String?>? routeResponseSelectionExpression,

  /// Target for the route, of the form `integrations/`*`IntegrationID`*, where *`IntegrationID`* is the identifier of an `aws.apigatewayv2.Integration` resource.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'apiKeyRequired': ?apiKeyRequired,
      'authorizationScopes': ?authorizationScopes,
      'authorizationType': ?authorizationType,
      'authorizerId': ?authorizerId,
      'modelSelectionExpression': ?modelSelectionExpression,
      'operationName': ?operationName,
      'region': ?region,
      'requestModels': ?requestModels,
      'requestParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RouteRequestParameter>,
            List<Map<String, dynamic>>
          >(
            requestParameters,
            (value) =>
                pulumi.Input.encodeList<
                  RouteRequestParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'routeKey': routeKey,
      'routeResponseSelectionExpression': ?routeResponseSelectionExpression,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      apiKeyRequired: pulumi.decodeOptionalInput(
        map['apiKeyRequired'],
        pulumi.decodeBool,
      ),
      authorizationScopes: pulumi.decodeOptionalInput(
        map['authorizationScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorizationType: pulumi.decodeOptionalInput(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      authorizerId: pulumi.decodeOptionalInput(
        map['authorizerId'],
        pulumi.decodeString,
      ),
      modelSelectionExpression: pulumi.decodeOptionalInput(
        map['modelSelectionExpression'],
        pulumi.decodeString,
      ),
      operationName: pulumi.decodeOptionalInput(
        map['operationName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestModels: pulumi.decodeOptionalInput(
        map['requestModels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requestParameters: pulumi.decodeOptionalInput(
        map['requestParameters'],
        (value) =>
            pulumi.decodeObjectList(value, RouteRequestParameter.fromMap),
      ),
      routeKey: pulumi.decodeInput(map['routeKey'], pulumi.decodeString),
      routeResponseSelectionExpression: pulumi.decodeOptionalInput(
        map['routeResponseSelectionExpression'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
