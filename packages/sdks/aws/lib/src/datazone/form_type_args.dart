// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'form_type_model.dart';
import 'form_type_timeouts.dart';

/// {@template pulumi_datazone_form_type_form_type_args_doc}
/// The set of arguments for FormType.
/// {@endtemplate}
/// {@macro pulumi_datazone_form_type_form_type_args_doc}
class const FormTypeArgs({
  /// Description of form type. Must have a length of between 1 and 2048 characters.
  final pulumi.Input<String?>? description,

  /// Identifier of the domain.
  required final pulumi.Input<String> domainIdentifier,

  /// Object of the model of the form type that contains the following attributes.
  required final pulumi.Input<FormTypeModel> model,

  /// Name of the form type. Must be the name of the structure in smithy document.
  final pulumi.Input<String?>? name,

  /// Identifier of project that owns the form type. Must follow regex of ^[a-zA-Z0-9_-]{1,36}.
  required final pulumi.Input<String> owningProjectIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Status of form type. Must be "ENABLED" or "DISABLED" If status is set to "ENABLED" terraform cannot delete the resource until it is manually changed in the AWS console.
  final pulumi.Input<String?>? status,
  final pulumi.Input<FormTypeTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'domainIdentifier': domainIdentifier,
      'model': pulumi.Input.mapInputValue<FormTypeModel, Map<String, dynamic>>(
        model,
        (value) => value.toMap(),
      ),
      'name': ?name,
      'owningProjectIdentifier': owningProjectIdentifier,
      'region': ?region,
      'status': ?status,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FormTypeTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      model: pulumi.decodeObjectInput(map['model'], FormTypeModel.fromMap),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      owningProjectIdentifier: pulumi.decodeInput(
        map['owningProjectIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FormTypeTimeouts.fromMap,
      ),
    );
  }
}
