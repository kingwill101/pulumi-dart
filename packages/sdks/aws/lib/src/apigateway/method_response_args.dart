// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_method_response_method_response_args_doc}
/// The set of arguments for MethodResponse.
/// {@endtemplate}
/// {@macro pulumi_apigateway_method_response_method_response_args_doc}
class const MethodResponseArgs({
  /// HTTP verb of the method resource (`GET`, `POST`, `PUT`, `DELETE`, `HEAD`, `OPTIONS`, `ANY`).
  required final pulumi.Input<String> httpMethod,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Resource identifier for the method resource.
  required final pulumi.Input<String> resourceId,

  /// Map specifying the model resources used for the response's content type. Response models are represented as a key/value map, with a content type as the key and a Model name as the value.
  final pulumi.Input<Map<String, String>?>? responseModels,

  /// Map specifying required or optional response parameters that API Gateway can send back to the caller. A key defines a method response header name and the associated value is a boolean flag indicating whether the method response parameter is required. The method response header names must match the pattern of `method.response.header.{name}`, where `name` is a valid and unique header name. The response parameter names defined here are available in the integration response to be mapped from an integration response header expressed in `integration.response.header.{name}`, a static value enclosed within a pair of single quotes (e.g., '`application/json'`), or a JSON expression from the back-end response payload in the form of `integration.response.body.{JSON-expression}`, where `JSON-expression` is a valid JSON expression without the `$` prefix.)
  final pulumi.Input<Map<String, bool>?>? responseParameters,

  /// String identifier of the associated REST API.
  required final pulumi.Input<dynamic> restApi,

  /// Method response's status code.
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'httpMethod': httpMethod,
      'region': ?region,
      'resourceId': resourceId,
      'responseModels': ?responseModels,
      'responseParameters': ?responseParameters,
      'restApi': restApi,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      httpMethod: pulumi.decodeInput(map['httpMethod'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      responseModels: pulumi.decodeOptionalInput(
        map['responseModels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      responseParameters: pulumi.decodeOptionalInput(
        map['responseParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}
