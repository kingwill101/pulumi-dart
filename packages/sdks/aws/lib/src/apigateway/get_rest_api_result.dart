// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_rest_api_endpoint_configuration.dart';

/// Result data returned by getRestApi.
class const GetRestApiResult({
  /// Source of the API key for requests.
  final String? apiKeySource,

  /// ARN of the REST API.
  final String? arn,

  /// List of binary media types supported by the REST API.
  final List<String>? binaryMediaTypes,

  /// Description of the REST API.
  final String? description,

  /// Endpoint access mode for the REST API.
  final String? endpointAccessMode,

  /// Endpoint configuration of this REST API showing the endpoint types of the API. See below.
  final List<GetRestApiEndpointConfiguration>? endpointConfigurations,

  /// Execution ARN part to be used in `lambdaPermission`'s `sourceArn` when allowing API Gateway to invoke a Lambda function, e.g., `arn:aws:execute-api:eu-west-2:123456789012:z4675bid1j`, which can be concatenated with allowed stage, method and resource path.
  final String? executionArn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Minimum response size to compress for the REST API.
  final String? minimumCompressionSize,
  final String? name,

  /// JSON formatted policy document that controls access to the API Gateway.
  final String? policy,
  final String? region,

  /// Set to the ID of the API Gateway Resource on the found REST API where the route matches '/'.
  final String? rootResourceId,

  /// TLS version + cipher suite for the REST API's default execute-api endpoint.
  final String? securityPolicy,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeySource': ?apiKeySource,
      'arn': ?arn,
      'binaryMediaTypes': ?binaryMediaTypes,
      'description': ?description,
      'endpointAccessMode': ?endpointAccessMode,
      'endpointConfigurations': ?switch (endpointConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRestApiEndpointConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'executionArn': ?executionArn,
      'id': ?id,
      'minimumCompressionSize': ?minimumCompressionSize,
      'name': ?name,
      'policy': ?policy,
      'region': ?region,
      'rootResourceId': ?rootResourceId,
      'securityPolicy': ?securityPolicy,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeySource: pulumi.decodeOptional(
        map['apiKeySource'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      binaryMediaTypes: pulumi.decodeOptional(
        map['binaryMediaTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpointAccessMode: pulumi.decodeOptional(
        map['endpointAccessMode'],
        pulumi.decodeString,
      ),
      endpointConfigurations: pulumi.decodeOptional(
        map['endpointConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRestApiEndpointConfiguration.fromMap,
        ),
      ),
      executionArn: pulumi.decodeOptional(
        map['executionArn'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      minimumCompressionSize: pulumi.decodeOptional(
        map['minimumCompressionSize'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policy: pulumi.decodeOptional(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootResourceId: pulumi.decodeOptional(
        map['rootResourceId'],
        pulumi.decodeString,
      ),
      securityPolicy: pulumi.decodeOptional(
        map['securityPolicy'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
