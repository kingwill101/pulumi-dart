// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_config_remote_config_parameter_group_parameter_conditional_value.dart';
import 'remote_config_remote_config_parameter_group_parameter_default_value.dart';

class const RemoteConfigRemoteConfigParameterGroupParameter({
  /// The conditionName of the highest priority
  /// (the one listed first in the RemoteConfig's conditions list) determines
  /// the value of this parameter.
  /// Only one of useInAppDefault or value may be specified.
  /// Structure is documented below.
  final pulumi.Input<
    List<RemoteConfigRemoteConfigParameterGroupParameterConditionalValue>?
  >?
  conditionalValues,

  /// Value to set the parameter to, when none of the named conditions evaluate to true.
  /// Only one of useInAppDefault or value may be specified.
  /// Structure is documented below.
  final pulumi.Input<
    RemoteConfigRemoteConfigParameterGroupParameterDefaultValue?
  >?
  defaultValue,

  /// A description for this Parameter. Its length must be less than or equal to
  /// 256 characters . A description may contain any Unicode characters.
  final pulumi.Input<String?>? description,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> parameterName,

  /// The data type for all values of this parameter in the current version of
  /// the template.
  /// Default value is `STRING`.
  /// Possible values are: `STRING`, `BOOLEAN`, `NUMBER`, `JSON`.
  final pulumi.Input<String?>? valueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalValues':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              RemoteConfigRemoteConfigParameterGroupParameterConditionalValue
            >,
            List<Map<String, dynamic>>
          >(
            conditionalValues,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigParameterGroupParameterConditionalValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultValue':
          ?pulumi.Input.mapOptionalInputValue<
            RemoteConfigRemoteConfigParameterGroupParameterDefaultValue,
            Map<String, dynamic>
          >(defaultValue, (value) => value.toMap()),
      'description': ?description,
      'parameterName': parameterName,
      'valueType': ?valueType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalValues: pulumi.decodeOptionalInput(
        map['conditionalValues'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigParameterGroupParameterConditionalValue
              .fromMap,
        ),
      ),
      defaultValue: pulumi.decodeOptionalObjectInput(
        map['defaultValue'],
        RemoteConfigRemoteConfigParameterGroupParameterDefaultValue.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameterName: pulumi.decodeInput(
        map['parameterName'],
        pulumi.decodeString,
      ),
      valueType: pulumi.decodeOptionalInput(
        map['valueType'],
        pulumi.decodeString,
      ),
    );
  }
}
