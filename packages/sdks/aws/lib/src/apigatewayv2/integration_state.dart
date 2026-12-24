// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_response_parameter.dart';
import 'integration_tls_config.dart';

/// Input properties used for looking up and filtering Integration resources.
class const IntegrationState({
  /// API identifier.
  final pulumi.Input<String?>? apiId,

  /// ID of the VPC link for a private integration. Supported only for HTTP APIs. Must be between 1 and 1024 characters in length.
  final pulumi.Input<String?>? connectionId,

  /// Type of the network connection to the integration endpoint. Valid values: `INTERNET`, `VPC_LINK`. Default is `INTERNET`.
  final pulumi.Input<String?>? connectionType,

  /// How to handle response payload content type conversions. Valid values: `CONVERT_TO_BINARY`, `CONVERT_TO_TEXT`. Supported only for WebSocket APIs.
  final pulumi.Input<String?>? contentHandlingStrategy,

  /// Credentials required for the integration, if any.
  final pulumi.Input<String?>? credentialsArn,

  /// Description of the integration.
  final pulumi.Input<String?>? description,

  /// Integration's HTTP method. Must be specified if `integrationType` is not `MOCK`.
  final pulumi.Input<String?>? integrationMethod,

  /// [Integration response selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-integration-response-selection-expressions) for the integration.
  final pulumi.Input<String?>? integrationResponseSelectionExpression,

  /// AWS service action to invoke. Supported only for HTTP APIs when `integrationType` is `AWS_PROXY`. See the [AWS service integration reference](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-aws-services-reference.html) documentation for supported values. Must be between 1 and 128 characters in length.
  final pulumi.Input<String?>? integrationSubtype,

  /// Integration type of an integration. Valid values: `AWS` (supported only for WebSocket APIs), `AWS_PROXY`, `HTTP` (supported only for WebSocket APIs), `HTTP_PROXY`, `MOCK` (supported only for WebSocket APIs). For an HTTP API private integration, use `HTTP_PROXY`.
  final pulumi.Input<String?>? integrationType,

  /// URI of the Lambda function for a Lambda proxy integration, when `integrationType` is `AWS_PROXY`. For an `HTTP` integration, specify a fully-qualified URL. For an HTTP API private integration, specify the ARN of an Application Load Balancer listener, Network Load Balancer listener, or AWS Cloud Map service.
  final pulumi.Input<String?>? integrationUri,

  /// Pass-through behavior for incoming requests based on the Content-Type header in the request, and the available mapping templates specified as the `requestTemplates` attribute. Valid values: `WHEN_NO_MATCH`, `WHEN_NO_TEMPLATES`, `NEVER`. Default is `WHEN_NO_MATCH`. Supported only for WebSocket APIs.
  final pulumi.Input<String?>? passthroughBehavior,

  /// [Format of the payload](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-integrations-lambda.html#http-api-develop-integrations-lambda.proxy-format) sent to an integration. Valid values: `1.0`, `2.0`. Default is `1.0`.
  final pulumi.Input<String?>? payloadFormatVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// For WebSocket APIs, a key-value map specifying request parameters that are passed from the method request to the backend. For HTTP APIs with a specified `integrationSubtype`, a key-value map specifying parameters that are passed to `AWS_PROXY` integrations. For HTTP APIs without a specified `integrationSubtype`, a key-value map specifying how to transform HTTP requests before sending them to the backend. See the [Amazon API Gateway Developer Guide](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-parameter-mapping.html) for details.
  final pulumi.Input<Map<String, String>?>? requestParameters,

  /// Map of [Velocity](https://velocity.apache.org/) templates that are applied on the request payload based on the value of the Content-Type header sent by the client. Supported only for WebSocket APIs.
  final pulumi.Input<Map<String, String>?>? requestTemplates,

  /// Mappings to transform the HTTP response from a backend integration before returning the response to clients. Supported only for HTTP APIs.
  final pulumi.Input<List<IntegrationResponseParameter>?>? responseParameters,

  /// [Template selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-template-selection-expressions) for the integration.
  final pulumi.Input<String?>? templateSelectionExpression,

  /// Custom timeout between 50 and 29,000 milliseconds for WebSocket APIs and between 50 and 30,000 milliseconds for HTTP APIs. The default timeout is 29 seconds for WebSocket APIs and 30 seconds for HTTP APIs. this provider will only perform drift detection of its value when present in a configuration.
  final pulumi.Input<int?>? timeoutMilliseconds,

  /// TLS configuration for a private integration. Supported only for HTTP APIs.
  final pulumi.Input<IntegrationTlsConfig?>? tlsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': ?apiId,
      'connectionId': ?connectionId,
      'connectionType': ?connectionType,
      'contentHandlingStrategy': ?contentHandlingStrategy,
      'credentialsArn': ?credentialsArn,
      'description': ?description,
      'integrationMethod': ?integrationMethod,
      'integrationResponseSelectionExpression':
          ?integrationResponseSelectionExpression,
      'integrationSubtype': ?integrationSubtype,
      'integrationType': ?integrationType,
      'integrationUri': ?integrationUri,
      'passthroughBehavior': ?passthroughBehavior,
      'payloadFormatVersion': ?payloadFormatVersion,
      'region': ?region,
      'requestParameters': ?requestParameters,
      'requestTemplates': ?requestTemplates,
      'responseParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<IntegrationResponseParameter>,
            List<Map<String, dynamic>>
          >(
            responseParameters,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationResponseParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateSelectionExpression': ?templateSelectionExpression,
      'timeoutMilliseconds': ?timeoutMilliseconds,
      'tlsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationTlsConfig,
            Map<String, dynamic>
          >(tlsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeOptionalInput(map['apiId'], pulumi.decodeString),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      contentHandlingStrategy: pulumi.decodeOptionalInput(
        map['contentHandlingStrategy'],
        pulumi.decodeString,
      ),
      credentialsArn: pulumi.decodeOptionalInput(
        map['credentialsArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      integrationMethod: pulumi.decodeOptionalInput(
        map['integrationMethod'],
        pulumi.decodeString,
      ),
      integrationResponseSelectionExpression: pulumi.decodeOptionalInput(
        map['integrationResponseSelectionExpression'],
        pulumi.decodeString,
      ),
      integrationSubtype: pulumi.decodeOptionalInput(
        map['integrationSubtype'],
        pulumi.decodeString,
      ),
      integrationType: pulumi.decodeOptionalInput(
        map['integrationType'],
        pulumi.decodeString,
      ),
      integrationUri: pulumi.decodeOptionalInput(
        map['integrationUri'],
        pulumi.decodeString,
      ),
      passthroughBehavior: pulumi.decodeOptionalInput(
        map['passthroughBehavior'],
        pulumi.decodeString,
      ),
      payloadFormatVersion: pulumi.decodeOptionalInput(
        map['payloadFormatVersion'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestParameters: pulumi.decodeOptionalInput(
        map['requestParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requestTemplates: pulumi.decodeOptionalInput(
        map['requestTemplates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      responseParameters: pulumi.decodeOptionalInput(
        map['responseParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationResponseParameter.fromMap,
        ),
      ),
      templateSelectionExpression: pulumi.decodeOptionalInput(
        map['templateSelectionExpression'],
        pulumi.decodeString,
      ),
      timeoutMilliseconds: pulumi.decodeOptionalInput(
        map['timeoutMilliseconds'],
        pulumi.decodeInt,
      ),
      tlsConfig: pulumi.decodeOptionalObjectInput(
        map['tlsConfig'],
        IntegrationTlsConfig.fromMap,
      ),
    );
  }
}
