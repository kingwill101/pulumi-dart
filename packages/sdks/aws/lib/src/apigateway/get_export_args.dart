// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_export_get_export_args_doc}
/// Arguments for getExport.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_export_get_export_args_doc}
class const GetExportArgs({
  /// Content-type of the export. Valid values are `application/json` and `application/yaml` are supported for `exportType` `ofoas30` and `swagger`.
  final pulumi.Input<String?>? accepts,

  /// Type of export. Acceptable values are `oas30` for OpenAPI 3.0.x and `swagger` for Swagger/OpenAPI 2.0.
  required final pulumi.Input<String> exportType,

  /// Key-value map of query string parameters that specify properties of the export. the following parameters are supported: `extensions='integrations'` or `extensions='apigateway'` will export the API with x-amazon-apigateway-integration extensions. `extensions='authorizers'` will export the API with x-amazon-apigateway-authorizer extensions.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the associated REST API.
  required final pulumi.Input<String> restApiId,

  /// Name of the Stage that will be exported.
  required final pulumi.Input<String> stageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accepts': ?accepts,
      'exportType': exportType,
      'parameters': ?parameters,
      'region': ?region,
      'restApiId': restApiId,
      'stageName': stageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accepts: pulumi.decodeOptionalInput(map['accepts'], pulumi.decodeString),
      exportType: pulumi.decodeInput(map['exportType'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
      stageName: pulumi.decodeInput(map['stageName'], pulumi.decodeString),
    );
  }
}
