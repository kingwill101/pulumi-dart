// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rest_api_put_timeouts.dart';

/// {@template pulumi_apigateway_rest_api_put_rest_api_put_args_doc}
/// The set of arguments for RestApiPut.
/// {@endtemplate}
/// {@macro pulumi_apigateway_rest_api_put_rest_api_put_args_doc}
class const RestApiPutArgs({
  /// PUT request body containing external API definitions. Currently, only OpenAPI definition JSON/YAML files are supported. The maximum size of the API definition file is 6MB.
  required final pulumi.Input<String> body,

  /// Whether to rollback the API update when a warning is encountered. The default value is `false`.
  final pulumi.Input<bool?>? failOnWarnings,

  /// Map of customizations for importing the specification in the `body` argument. For example, to exclude DocumentationParts from an imported API, use `ignore = "documentation"`. Additional documentation, including other parameters such as `basepath`, can be found in the [API Gateway Developer Guide](https://docs.aws.amazon.com/apigateway/latest/developerguide/api-gateway-import-api.html).
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the associated REST API.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> restApiId,
  final pulumi.Input<RestApiPutTimeouts?>? timeouts,

  /// Map of arbitrary keys and values that, when changed, will trigger a redeployment. To force a redeployment without changing these keys/values, use the `-replace` option with `pulumi preview` or `pulumi up`.
  final pulumi.Input<Map<String, String>?>? triggers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': body,
      'failOnWarnings': ?failOnWarnings,
      'parameters': ?parameters,
      'region': ?region,
      'restApiId': restApiId,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RestApiPutTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'triggers': ?triggers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeInput(map['body'], pulumi.decodeString),
      failOnWarnings: pulumi.decodeOptionalInput(
        map['failOnWarnings'],
        pulumi.decodeBool,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RestApiPutTimeouts.fromMap,
      ),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
