// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_model_model_args_doc}
/// The set of arguments for Model.
/// {@endtemplate}
/// {@macro pulumi_apigateway_model_model_args_doc}
class const ModelArgs({
  /// Content type of the model
  required final pulumi.Input<String> contentType,

  /// Description of the model
  final pulumi.Input<String?>? description,

  /// Name of the model
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the associated REST API
  required final pulumi.Input<dynamic> restApi,

  /// Schema of the model in a JSON form
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentType': contentType,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'restApi': restApi,
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApi: pulumi.decodeInput(map['restApi'], (value) => value),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
