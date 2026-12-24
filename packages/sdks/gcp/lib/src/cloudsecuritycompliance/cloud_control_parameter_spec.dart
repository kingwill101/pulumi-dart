// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_default_value.dart';
import 'cloud_control_parameter_spec_sub_parameter.dart';
import 'cloud_control_parameter_spec_substitution_rule.dart';
import 'cloud_control_parameter_spec_validation.dart';

class const CloudControlParameterSpec({
  /// Possible parameter value types.
  /// Structure is documented below.
  final pulumi.Input<CloudControlParameterSpecDefaultValue?>? defaultValue,

  /// The description of the parameter. The maximum length is 2000 characters.
  final pulumi.Input<String?>? description,

  /// The display name of the parameter. The maximum length is 200 characters.
  final pulumi.Input<String?>? displayName,

  /// if the parameter is required
  required final pulumi.Input<bool> isRequired,

  /// The name of the parameter.
  required final pulumi.Input<String> name,

  /// The parameter spec of the cloud control.
  /// Structure is documented below.
  final pulumi.Input<List<CloudControlParameterSpecSubParameter>?>?
  subParameters,

  /// List of parameter substitutions.
  /// Structure is documented below.
  final pulumi.Input<List<CloudControlParameterSpecSubstitutionRule>?>?
  substitutionRules,

  /// Validation of the parameter.
  /// Structure is documented below.
  final pulumi.Input<CloudControlParameterSpecValidation?>? validation,

  /// Parameter value type.
  /// Possible values:
  /// STRING
  /// BOOLEAN
  /// STRINGLIST
  /// NUMBER
  /// ONEOF
  required final pulumi.Input<String> valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecDefaultValue,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'isRequired': isRequired,
      'name': name,
      'subParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudControlParameterSpecSubParameter>,
            List<Map<String, dynamic>>
          >(
            subParameters,
            (value) =>
                pulumi.Input.encodeList<
                  CloudControlParameterSpecSubParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'substitutionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudControlParameterSpecSubstitutionRule>,
            List<Map<String, dynamic>>
          >(
            substitutionRules,
            (value) =>
                pulumi.Input.encodeList<
                  CloudControlParameterSpecSubstitutionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        CloudControlParameterSpecDefaultValue.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isRequired: pulumi.decodeInput(map['isRequired'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subParameters: pulumi.decodeOptionalInput(
        map['subParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudControlParameterSpecSubParameter.fromMap,
        ),
      ),
      substitutionRules: pulumi.decodeOptionalInput(
        map['substitutionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudControlParameterSpecSubstitutionRule.fromMap,
        ),
      ),
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        CloudControlParameterSpecValidation.fromMap,
      ),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
