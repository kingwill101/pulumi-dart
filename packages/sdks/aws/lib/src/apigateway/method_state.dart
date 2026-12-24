// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Method resources.
class const MethodState({
  /// Specify if the method requires an API key
  final pulumi.Input<bool?>? apiKeyRequired,

  /// Type of authorization used for the method (`NONE`, `CUSTOM`, `AWS_IAM`, `COGNITO_USER_POOLS`)
  final pulumi.Input<String?>? authorization,

  /// Authorization scopes used when the authorization is `COGNITO_USER_POOLS`
  final pulumi.Input<List<String>?>? authorizationScopes,

  /// Authorizer ID to be used when the authorization is `CUSTOM` or `COGNITO_USER_POOLS`
  final pulumi.Input<String?>? authorizerId,

  /// HTTP Method (`GET`, `POST`, `PUT`, `DELETE`, `HEAD`, `OPTIONS`, `ANY`)
  final pulumi.Input<String?>? httpMethod,

  /// Function name that will be given to the method when generating an SDK through API Gateway. If omitted, API Gateway will generate a function name based on the resource path and HTTP verb.
  final pulumi.Input<String?>? operationName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of the API models used for the request's content type where key is the content type (e.g., `application/json`) and value is either `Error`, `Empty` (built-in models) or `aws.apigateway.Model`'s `name`.
  final pulumi.Input<Map<String, String>?>? requestModels,

  /// Map of request parameters (from the path, query string and headers) that should be passed to the integration. The boolean value indicates whether the parameter is required (`true`) or optional (`false`). For example: `requestParameters = {"method.request.header.X-Some-Header" = true "method.request.querystring.some-query-param" = true}` would define that the header `X-Some-Header` and the query string `some-query-param` must be provided in the request.
  final pulumi.Input<Map<String, bool>?>? requestParameters,

  /// ID of a `aws.apigateway.RequestValidator`
  final pulumi.Input<String?>? requestValidatorId,

  /// API resource ID
  final pulumi.Input<String?>? resourceId,

  /// ID of the associated REST API
  final pulumi.Input<dynamic>? restApi,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKeyRequired': ?apiKeyRequired,
      'authorization': ?authorization,
      'authorizationScopes': ?authorizationScopes,
      'authorizerId': ?authorizerId,
      'httpMethod': ?httpMethod,
      'operationName': ?operationName,
      'region': ?region,
      'requestModels': ?requestModels,
      'requestParameters': ?requestParameters,
      'requestValidatorId': ?requestValidatorId,
      'resourceId': ?resourceId,
      'restApi': ?restApi,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKeyRequired: pulumi.decodeOptionalInput(
        map['apiKeyRequired'],
        pulumi.decodeBool,
      ),
      authorization: pulumi.decodeOptionalInput(
        map['authorization'],
        pulumi.decodeString,
      ),
      authorizationScopes: pulumi.decodeOptionalInput(
        map['authorizationScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authorizerId: pulumi.decodeOptionalInput(
        map['authorizerId'],
        pulumi.decodeString,
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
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
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      requestValidatorId: pulumi.decodeOptionalInput(
        map['requestValidatorId'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      restApi: pulumi.decodeOptionalInput(map['restApi'], (value) => value),
    );
  }
}
