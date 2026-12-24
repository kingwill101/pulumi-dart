// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigatewayv2_integration_response_integration_response_args_doc}
/// The set of arguments for IntegrationResponse.
/// {@endtemplate}
/// {@macro pulumi_apigatewayv2_integration_response_integration_response_args_doc}
class const IntegrationResponseArgs({
  /// API identifier.
  required final pulumi.Input<String> apiId,

  /// How to handle response payload content type conversions. Valid values: `CONVERT_TO_BINARY`, `CONVERT_TO_TEXT`.
  final pulumi.Input<String?>? contentHandlingStrategy,

  /// Identifier of the `aws.apigatewayv2.Integration`.
  required final pulumi.Input<String> integrationId,

  /// Integration response key.
  required final pulumi.Input<String> integrationResponseKey,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of Velocity templates that are applied on the request payload based on the value of the Content-Type header sent by the client.
  final pulumi.Input<Map<String, String>?>? responseTemplates,

  /// [Template selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-template-selection-expressions) for the integration response.
  final pulumi.Input<String?>? templateSelectionExpression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'contentHandlingStrategy': ?contentHandlingStrategy,
      'integrationId': integrationId,
      'integrationResponseKey': integrationResponseKey,
      'region': ?region,
      'responseTemplates': ?responseTemplates,
      'templateSelectionExpression': ?templateSelectionExpression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      contentHandlingStrategy: pulumi.decodeOptionalInput(
        map['contentHandlingStrategy'],
        pulumi.decodeString,
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      integrationResponseKey: pulumi.decodeInput(
        map['integrationResponseKey'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      responseTemplates: pulumi.decodeOptionalInput(
        map['responseTemplates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateSelectionExpression: pulumi.decodeOptionalInput(
        map['templateSelectionExpression'],
        pulumi.decodeString,
      ),
    );
  }
}
