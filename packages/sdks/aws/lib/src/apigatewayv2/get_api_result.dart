// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_api_cors_configuration.dart';

/// Result data returned by getApi.
class const GetApiResult({
  /// URI of the API, of the form `https://{api-id}.execute-api.{region}.amazonaws.com` for HTTP APIs and `wss://{api-id}.execute-api.{region}.amazonaws.com` for WebSocket APIs.
  final String? apiEndpoint,
  final String? apiId,

  /// [API key selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-apikey-selection-expressions). Applicable for WebSocket APIs.
  final String? apiKeySelectionExpression,

  /// ARN of the API.
  final String? arn,

  /// Cross-origin resource sharing (CORS) [configuration](https://docs.aws.amazon.com/apigateway/latest/developerguide/http-api-cors.html). Applicable for HTTP APIs. See below.
  final List<GetApiCorsConfiguration>? corsConfigurations,

  /// Description of the API.
  final String? description,

  /// Whether clients can invoke the API by using the default `execute-api` endpoint.
  final bool? disableExecuteApiEndpoint,

  /// ARN prefix to be used in an `aws.lambda.Permission`'s `sourceArn` attribute or in an `aws.iam.Policy` to authorize access to the [`@connections` API](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-how-to-call-websocket-api-connections.html). See the [Amazon API Gateway Developer Guide](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-control-access-iam.html) for details.
  final String? executionArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IP address types that can invoke an API.
  final String? ipAddressType,

  /// Name of the API.
  final String? name,

  /// API protocol.
  final String? protocolType,
  final String? region,

  /// [Route selection expression](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-websocket-api-selection-expressions.html#apigateway-websocket-api-route-selection-expressions) for the API.
  final String? routeSelectionExpression,

  /// Map of resource tags.
  final Map<String, String>? tags,

  /// Version identifier for the API.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiEndpoint': ?apiEndpoint,
      'apiId': ?apiId,
      'apiKeySelectionExpression': ?apiKeySelectionExpression,
      'arn': ?arn,
      'corsConfigurations': ?switch (corsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetApiCorsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'disableExecuteApiEndpoint': ?disableExecuteApiEndpoint,
      'executionArn': ?executionArn,
      'id': ?id,
      'ipAddressType': ?ipAddressType,
      'name': ?name,
      'protocolType': ?protocolType,
      'region': ?region,
      'routeSelectionExpression': ?routeSelectionExpression,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiEndpoint: pulumi.decodeOptional(
        map['apiEndpoint'],
        pulumi.decodeString,
      ),
      apiId: pulumi.decodeOptional(map['apiId'], pulumi.decodeString),
      apiKeySelectionExpression: pulumi.decodeOptional(
        map['apiKeySelectionExpression'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      corsConfigurations: pulumi.decodeOptional(
        map['corsConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetApiCorsConfiguration.fromMap),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disableExecuteApiEndpoint: pulumi.decodeOptional(
        map['disableExecuteApiEndpoint'],
        pulumi.decodeBool,
      ),
      executionArn: pulumi.decodeOptional(
        map['executionArn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddressType: pulumi.decodeOptional(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protocolType: pulumi.decodeOptional(
        map['protocolType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      routeSelectionExpression: pulumi.decodeOptional(
        map['routeSelectionExpression'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
