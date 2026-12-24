// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'form_type_import.dart';
import 'form_type_model.dart';
import 'form_type_timeouts.dart';

/// Input properties used for looking up and filtering FormType resources.
class const FormTypeState({
  /// Creation time of the Form Type.
  final pulumi.Input<String?>? createdAt,

  /// Creator of the Form Type.
  final pulumi.Input<String?>? createdBy,

  /// Description of form type. Must have a length of between 1 and 2048 characters.
  final pulumi.Input<String?>? description,

  /// Identifier of the domain.
  final pulumi.Input<String?>? domainIdentifier,
  final pulumi.Input<List<FormTypeImport>?>? imports,

  /// Object of the model of the form type that contains the following attributes.
  final pulumi.Input<FormTypeModel?>? model,

  /// Name of the form type. Must be the name of the structure in smithy document.
  final pulumi.Input<String?>? name,

  /// Origin domain ID of the Form Type.
  final pulumi.Input<String?>? originDomainId,

  /// Origin project ID of the Form Type.
  final pulumi.Input<String?>? originProjectId,

  /// Identifier of project that owns the form type. Must follow regex of ^[a-zA-Z0-9_-]{1,36}.
  final pulumi.Input<String?>? owningProjectIdentifier,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Revision of the Form Type.
  final pulumi.Input<String?>? revision,

  /// Status of form type. Must be "ENABLED" or "DISABLED" If status is set to "ENABLED" terraform cannot delete the resource until it is manually changed in the AWS console.
  final pulumi.Input<String?>? status,
  final pulumi.Input<FormTypeTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'description': ?description,
      'domainIdentifier': ?domainIdentifier,
      'imports':
          ?pulumi.Input.mapOptionalInputValue<
            List<FormTypeImport>,
            List<Map<String, dynamic>>
          >(
            imports,
            (value) =>
                pulumi.Input.encodeList<FormTypeImport, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            FormTypeModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'name': ?name,
      'originDomainId': ?originDomainId,
      'originProjectId': ?originProjectId,
      'owningProjectIdentifier': ?owningProjectIdentifier,
      'region': ?region,
      'revision': ?revision,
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      domainIdentifier: pulumi.decodeOptionalInput(
        map['domainIdentifier'],
        pulumi.decodeString,
      ),
      imports: pulumi.decodeOptionalInput(
        map['imports'],
        (value) => pulumi.decodeObjectList(value, FormTypeImport.fromMap),
      ),
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        FormTypeModel.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      originDomainId: pulumi.decodeOptionalInput(
        map['originDomainId'],
        pulumi.decodeString,
      ),
      originProjectId: pulumi.decodeOptionalInput(
        map['originProjectId'],
        pulumi.decodeString,
      ),
      owningProjectIdentifier: pulumi.decodeOptionalInput(
        map['owningProjectIdentifier'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        FormTypeTimeouts.fromMap,
      ),
    );
  }
}
