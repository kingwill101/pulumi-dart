// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_response_response_args_doc}
/// The set of arguments for Response.
/// {@endtemplate}
/// {@macro pulumi_apigateway_response_response_args_doc}
class const ResponseArgs({
  /// Region where this resource will be managed. See the [AWS Documentation](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints) for supported values. Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of parameters (paths, query strings and headers) of the Gateway Response.
  final pulumi.Input<Map<String, String>?>? responseParameters,

  /// Map of templates used to transform the response body.
  final pulumi.Input<Map<String, String>?>? responseTemplates,

  /// Response type of the associated GatewayResponse. See the [AWS Documentation](https://docs.aws.amazon.com/apigateway/latest/developerguide/supported-gateway-response-types.html) for supported values.
  required final pulumi.Input<String> responseType,

  /// String identifier of the associated REST API.
  required final pulumi.Input<String> restApiId,

  /// HTTP status code of the Gateway Response.
  final pulumi.Input<String?>? statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'responseParameters': ?responseParameters,
      'responseTemplates': ?responseTemplates,
      'responseType': responseType,
      'restApiId': restApiId,
      'statusCode': ?statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      responseParameters: pulumi.decodeOptionalInput(
        map['responseParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      responseTemplates: pulumi.decodeOptionalInput(
        map['responseTemplates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      responseType: pulumi.decodeInput(
        map['responseType'],
        pulumi.decodeString,
      ),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
      statusCode: pulumi.decodeOptionalInput(
        map['statusCode'],
        pulumi.decodeString,
      ),
    );
  }
}
