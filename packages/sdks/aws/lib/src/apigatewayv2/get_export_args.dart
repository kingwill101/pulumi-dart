// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigatewayv2_get_export_get_export_args_doc}
/// Arguments for getExport.
/// {@endtemplate}
/// {@macro pulumi_apigatewayv2_get_export_get_export_args_doc}
class const GetExportArgs({
  /// API identifier.
  required final pulumi.Input<String> apiId,

  /// Version of the API Gateway export algorithm. API Gateway uses the latest version by default. Currently, the only supported version is `1.0`.
  final pulumi.Input<String?>? exportVersion,

  /// Whether to include API Gateway extensions in the exported API definition. API Gateway extensions are included by default.
  final pulumi.Input<bool?>? includeExtensions,

  /// Output type of the exported definition file. Valid values are `JSON` and `YAML`.
  required final pulumi.Input<String> outputType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Version of the API specification to use. `OAS30`, for OpenAPI 3.0, is the only supported value.
  required final pulumi.Input<String> specification,

  /// Name of the API stage to export. If you don't specify this property, a representation of the latest API configuration is exported.
  final pulumi.Input<String?>? stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiId': apiId,
      'exportVersion': ?exportVersion,
      'includeExtensions': ?includeExtensions,
      'outputType': outputType,
      'region': ?region,
      'specification': specification,
      'stageName': ?stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiId: pulumi.decodeInput(map['apiId'], pulumi.decodeString),
      exportVersion: pulumi.decodeOptionalInput(
        map['exportVersion'],
        pulumi.decodeString,
      ),
      includeExtensions: pulumi.decodeOptionalInput(
        map['includeExtensions'],
        pulumi.decodeBool,
      ),
      outputType: pulumi.decodeInput(map['outputType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      specification: pulumi.decodeInput(
        map['specification'],
        pulumi.decodeString,
      ),
      stageName: pulumi.decodeOptionalInput(
        map['stageName'],
        pulumi.decodeString,
      ),
    );
  }
}
