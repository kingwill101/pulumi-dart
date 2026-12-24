// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_integration_response_integration_response_args_doc}
/// The set of arguments for IntegrationResponse.
/// {@endtemplate}
/// {@macro pulumi_apigateway_integration_response_integration_response_args_doc}
class const IntegrationResponseArgs({
  /// How to handle request payload content type conversions. Supported values are `CONVERT_TO_BINARY` and `CONVERT_TO_TEXT`. If this property is not defined, the response payload will be passed through from the integration response to the method response without modification.
  final pulumi.Input<String?>? contentHandling,

  /// HTTP method (`GET`, `POST`, `PUT`, `DELETE`, `HEAD`, `OPTIONS`, `ANY`).
  required final pulumi.Input<String> httpMethod,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// API resource ID.
  required final pulumi.Input<String> resourceId,

  /// Map of response parameters that can be read from the backend response. For example: `responseParameters = { "method.response.header.X-Some-Header" = "integration.response.header.X-Some-Other-Header" }`.
  final pulumi.Input<Map<String, String>?>? responseParameters,

  /// Map of templates used to transform the integration response body.
  final pulumi.Input<Map<String, String>?>? responseTemplates,

  /// ID of the associated REST API.
  required final pulumi.Input<dynamic> restApi,

  /// Regular expression pattern used to choose an integration response based on the response from the backend. Omit configuring this to make the integration the default one. If the backend is an `AWS` Lambda function, the AWS Lambda function error header is matched. For all other `HTTP` and `AWS` backends, the HTTP status code is matched.
  final pulumi.Input<String?>? selectionPattern,

  /// HTTP status code.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> statusCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentHandling': ?contentHandling,
      'httpMethod': httpMethod,
      'region': ?region,
      'resourceId': resourceId,
      'responseParameters': ?responseParameters,
      'responseTemplates': ?responseTemplates,
      'restApi': restApi,
      'selectionPattern': ?selectionPattern,
      'statusCode': statusCode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentHandling: pulumi.decodeOptionalInput(
        map['contentHandling'],
        pulumi.decodeString,
      ),
      httpMethod: pulumi.decodeInput(map['httpMethod'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      responseParameters: pulumi.decodeOptionalInput(
        map['responseParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      responseTemplates: pulumi.decodeOptionalInput(
        map['responseTemplates'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      selectionPattern: pulumi.decodeOptionalInput(
        map['selectionPattern'],
        pulumi.decodeString,
      ),
      statusCode: pulumi.decodeInput(map['statusCode'], pulumi.decodeString),
    );
  }
}
