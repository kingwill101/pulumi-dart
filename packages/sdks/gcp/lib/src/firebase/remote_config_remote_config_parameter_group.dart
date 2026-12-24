// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_config_remote_config_parameter_group_parameter.dart';

class const RemoteConfigRemoteConfigParameterGroup({
  /// A description for the group. Its length must be less than or equal to 256
  /// characters. A description may contain any Unicode characters.
  final pulumi.Input<String?>? description,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> parameterGroupName,

  /// Map of parameter keys to their optional default values and optional
  /// conditional values for parameters that belong to this group.
  /// A parameter only appears once per RemoteConfig: an ungrouped parameter
  /// appears at the top level; a parameter organized within a group appears
  /// within its group's map of parameters.
  /// Structure is documented below.
  final pulumi.Input<List<RemoteConfigRemoteConfigParameterGroupParameter>?>?
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'parameterGroupName': parameterGroupName,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemoteConfigRemoteConfigParameterGroupParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigParameterGroupParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      parameterGroupName: pulumi.decodeInput(
        map['parameterGroupName'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigParameterGroupParameter.fromMap,
        ),
      ),
    );
  }
}
