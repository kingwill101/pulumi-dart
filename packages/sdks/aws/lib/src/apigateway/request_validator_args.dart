// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_request_validator_request_validator_args_doc}
/// The set of arguments for RequestValidator.
/// {@endtemplate}
/// {@macro pulumi_apigateway_request_validator_request_validator_args_doc}
class const RequestValidatorArgs({
  /// Name of the request validator
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated Rest API
  required final pulumi.Input<dynamic> restApi,

  /// Boolean whether to validate request body. Defaults to `false`.
  final pulumi.Input<bool?>? validateRequestBody,

  /// Boolean whether to validate request parameters. Defaults to `false`.
  final pulumi.Input<bool?>? validateRequestParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'region': ?region,
      'restApi': restApi,
      'validateRequestBody': ?validateRequestBody,
      'validateRequestParameters': ?validateRequestParameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      validateRequestBody: pulumi.decodeOptionalInput(
        map['validateRequestBody'],
        pulumi.decodeBool,
      ),
      validateRequestParameters: pulumi.decodeOptionalInput(
        map['validateRequestParameters'],
        pulumi.decodeBool,
      ),
    );
  }
}
