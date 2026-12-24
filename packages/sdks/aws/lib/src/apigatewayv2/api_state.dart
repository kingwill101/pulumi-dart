// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_cors_configuration.dart';

/// Input properties used for looking up and filtering Api resources.
class const ApiState({
  /// URI of the API, of the form `https://{api-id}.execute-api.{region}.amazonaws.com` for HTTP APIs and `wss://{api-id}.execute-api.{region}.amazonaws.com` for WebSocket APIs.
  final pulumi.Input<String?>? apiEndpoint,

  /// [API key selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions). Valid values: `$context.authorizer.usageIdentifierKey`, `$request.header.x-api-key`. Defaults to `$request.header.x-api-key`. Applicable for WebSocket APIs.
  final pulumi.Input<String?>? apiKeySelectionExpression,

  /// ARN of the API.
  final pulumi.Input<String?>? arn,

  /// OpenAPI specification that defines the set of routes and integrations to create as part of the HTTP APIs. Supported only for HTTP APIs.
  final pulumi.Input<String?>? body,

  /// Cross-origin resource sharing (CORS) [configuration](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-cors.html). Applicable for HTTP APIs. See `corsConfiguration` Block below.
  final pulumi.Input<ApiCorsConfiguration?>? corsConfiguration,

  /// Part of _quick create_. Specifies any credentials required for the integration. Applicable for HTTP APIs.
  final pulumi.Input<String?>? credentialsArn,

  /// Description of the API. Must be less than or equal to 1024 characters in length.
  final pulumi.Input<String?>? description,

  /// Whether clients can invoke the API by using the default `execute-api` endpoint. By default, clients can invoke the API with the default `{api_id}.execute-api.{region}.amazonaws.com endpoint`. To require that clients use a custom domain name to invoke the API, disable the default endpoint.
  final pulumi.Input<bool?>? disableExecuteApiEndpoint,

  /// ARN prefix to be used in an `aws.lambda.Permission`'s `sourceArn` attribute or in an `aws.iam.Policy` to authorize access to the [`@connections` API](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-how-to-call-websocket-api-connections.html). See the [Amazon API Gateway Developer Guide](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-control-access-iam.html) for details.
  final pulumi.Input<String?>? executionArn,

  /// Whether warnings should return an error while API Gateway is creating or updating the resource using an OpenAPI specification. Defaults to `false`. Applicable for HTTP APIs.
  final pulumi.Input<bool?>? failOnWarnings,

  /// IP address types that can invoke the API. Valid values: `ipv4`, `dualstack`. Use `ipv4` to allow only IPv4 addresses to invoke your API, or use `dualstack` to allow both IPv4 and IPv6 addresses to invoke your API. Defaults to `ipv4`.
  final pulumi.Input<String?>? ipAddressType,

  /// Name of the API. Must be less than or equal to 128 characters in length.
  final pulumi.Input<String?>? name,

  /// API protocol. Valid values: `HTTP`, `WEBSOCKET`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? protocolType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Part of _quick create_. Specifies any [route key](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-develop-routes.html). Applicable for HTTP APIs.
  final pulumi.Input<String?>? routeKey,

  /// [Route selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-route-selection-expressions) for the API. Defaults to `$request.method $request.path`.
  final pulumi.Input<String?>? routeSelectionExpression,

  /// Map of tags to assign to the API. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Part of _quick create_. Quick create produces an API with an integration, a default catch-all route, and a default stage which is configured to automatically deploy changes. For HTTP integrations, specify a fully qualified URL. For Lambda integrations, specify a function ARN. The type of the integration will be `HTTP_PROXY` or `AWS_PROXY`, respectively. Applicable for HTTP APIs.
  final pulumi.Input<String?>? target,

  /// Version identifier for the API. Must be between 1 and 64 characters in length.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': ?apiEndpoint,
      'apiKeySelectionExpression': ?apiKeySelectionExpression,
      'arn': ?arn,
      'body': ?body,
      'corsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApiCorsConfiguration,
            Map<String, dynamic>
          >(corsConfiguration, (value) => value.toMap()),
      'credentialsArn': ?credentialsArn,
      'description': ?description,
      'disableExecuteApiEndpoint': ?disableExecuteApiEndpoint,
      'executionArn': ?executionArn,
      'failOnWarnings': ?failOnWarnings,
      'ipAddressType': ?ipAddressType,
      'name': ?name,
      'protocolType': ?protocolType,
      'region': ?region,
      'routeKey': ?routeKey,
      'routeSelectionExpression': ?routeSelectionExpression,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'target': ?target,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptionalInput(
        map['apiEndpoint'],
        pulumi.decodeString,
      ),
      apiKeySelectionExpression: pulumi.decodeOptionalInput(
        map['apiKeySelectionExpression'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      corsConfiguration: pulumi.decodeOptionalObjectInput(
        map['corsConfiguration'],
        ApiCorsConfiguration.fromMap,
      ),
      credentialsArn: pulumi.decodeOptionalInput(
        map['credentialsArn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableExecuteApiEndpoint: pulumi.decodeOptionalInput(
        map['disableExecuteApiEndpoint'],
        pulumi.decodeBool,
      ),
      executionArn: pulumi.decodeOptionalInput(
        map['executionArn'],
        pulumi.decodeString,
      ),
      failOnWarnings: pulumi.decodeOptionalInput(
        map['failOnWarnings'],
        pulumi.decodeBool,
      ),
      ipAddressType: pulumi.decodeOptionalInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocolType: pulumi.decodeOptionalInput(
        map['protocolType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routeKey: pulumi.decodeOptionalInput(
        map['routeKey'],
        pulumi.decodeString,
      ),
      routeSelectionExpression: pulumi.decodeOptionalInput(
        map['routeSelectionExpression'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
