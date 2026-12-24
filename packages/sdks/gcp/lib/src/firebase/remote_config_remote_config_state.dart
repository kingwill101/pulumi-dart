// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_config_remote_config_condition.dart';
import 'remote_config_remote_config_parameter.dart';
import 'remote_config_remote_config_parameter_group.dart';
import 'remote_config_remote_config_version.dart';

/// Input properties used for looking up and filtering RemoteConfigRemoteConfig resources.
class const RemoteConfigRemoteConfigState({
  /// A list of conditions in descending order by priority.
  /// The values of the condition names must be unique.
  /// Structure is documented below.
  final pulumi.Input<List<RemoteConfigRemoteConfigCondition>?>? conditions,

  /// (Output)
  /// Display name.
  final pulumi.Input<String?>? name,

  /// Map of parameter group names to their descriptions and grouped parameters.
  /// A group's name is mutable but must be unique among groups in the config.
  /// The name is limited to 256 characters and intended to be human-readable.
  /// Any Unicode characters are allowed.
  /// Groups have a list of parameters which allows users of the API to group
  /// parameters that are associated with the same feature or theme together for
  /// easy organizational access.
  /// For example, a parameter group with the name "Search V2" may have the
  /// `description` "New mobile search view" and contain parameters for the new
  /// search's layout and font.
  /// Structure is documented below.
  final pulumi.Input<List<RemoteConfigRemoteConfigParameterGroup>?>?
  parameterGroups,

  /// Map of parameter keys to their optional default values and optional
  /// conditional values.
  /// Structure is documented below.
  final pulumi.Input<List<RemoteConfigRemoteConfigParameter>?>? parameters,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Contains all metadata about a particular version of the Remote Config
  /// template.
  /// All fields are set at the time the specified Remote Config template was
  /// written.
  /// Structure is documented below.
  final pulumi.Input<List<RemoteConfigRemoteConfigVersion>?>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemoteConfigRemoteConfigCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'parameterGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemoteConfigRemoteConfigParameterGroup>,
            List<Map<String, dynamic>>
          >(
            parameterGroups,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigParameterGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemoteConfigRemoteConfigParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'project': ?project,
      'versions':
          ?pulumi.Input.mapOptionalInputValue<
            List<RemoteConfigRemoteConfigVersion>,
            List<Map<String, dynamic>>
          >(
            versions,
            (value) =>
                pulumi.Input.encodeList<
                  RemoteConfigRemoteConfigVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigCondition.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameterGroups: pulumi.decodeOptionalInput(
        map['parameterGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigParameterGroup.fromMap,
        ),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigParameter.fromMap,
        ),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      versions: pulumi.decodeOptionalInput(
        map['versions'],
        (value) => pulumi.decodeObjectList(
          value,
          RemoteConfigRemoteConfigVersion.fromMap,
        ),
      ),
    );
  }
}
