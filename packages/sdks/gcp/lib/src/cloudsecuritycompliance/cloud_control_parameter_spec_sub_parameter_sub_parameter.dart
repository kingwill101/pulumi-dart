// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_control_parameter_spec_sub_parameter_sub_parameter_default_value.dart';
import 'cloud_control_parameter_spec_sub_parameter_sub_parameter_substitution_rule.dart';
import 'cloud_control_parameter_spec_sub_parameter_sub_parameter_validation.dart';

class const CloudControlParameterSpecSubParameterSubParameter({
  /// Possible parameter value types.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterSubParameterDefaultValue?
  >?
  defaultValue,

  /// The description of the parameter. The maximum length is 2000 characters.
  final pulumi.Input<String?>? description,

  /// The display name of the parameter. The maximum length is 200 characters.
  final pulumi.Input<String?>? displayName,

  /// if the parameter is required
  required final pulumi.Input<bool> isRequired,

  /// The name of the parameter.
  required final pulumi.Input<String> name,

  /// The parameter spec of the cloud control, in JSON format.
  final pulumi.Input<String?>? subParameters,

  /// List of parameter substitutions.
  /// Structure is documented below.
  final pulumi.Input<
    List<CloudControlParameterSpecSubParameterSubParameterSubstitutionRule>?
  >?
  substitutionRules,

  /// Validation of the parameter.
  /// Structure is documented below.
  final pulumi.Input<
    CloudControlParameterSpecSubParameterSubParameterValidation?
  >?
  validation,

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
            CloudControlParameterSpecSubParameterSubParameterDefaultValue,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'isRequired': isRequired,
      'name': name,
      'subParameters': ?subParameters,
      'substitutionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              CloudControlParameterSpecSubParameterSubParameterSubstitutionRule
            >,
            List<Map<String, dynamic>>
          >(
            substitutionRules,
            (value) =>
                pulumi.Input.encodeList<
                  CloudControlParameterSpecSubParameterSubParameterSubstitutionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            CloudControlParameterSpecSubParameterSubParameterValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
      'valueType': valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        CloudControlParameterSpecSubParameterSubParameterDefaultValue.fromMap,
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
        pulumi.decodeString,
      ),
      substitutionRules: pulumi.decodeOptionalInput(
        map['substitutionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudControlParameterSpecSubParameterSubParameterSubstitutionRule
              .fromMap,
        ),
      ),
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        CloudControlParameterSpecSubParameterSubParameterValidation.fromMap,
      ),
      valueType: pulumi.decodeInput(map['valueType'], pulumi.decodeString),
    );
  }
}
