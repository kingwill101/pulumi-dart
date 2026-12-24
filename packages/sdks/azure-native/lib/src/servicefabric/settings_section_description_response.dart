// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'settings_parameter_description_response.dart';

/// Describes a section in the fabric settings of the cluster.
class const SettingsSectionDescriptionResponse({
  /// The section name of the fabric settings.
  required final pulumi.Input<String> name,

  /// The collection of parameters in the section.
  required final pulumi.Input<List<SettingsParameterDescriptionResponse>>
  parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'parameters':
          pulumi.Input.mapInputValue<
            List<SettingsParameterDescriptionResponse>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  SettingsParameterDescriptionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          SettingsParameterDescriptionResponse.fromMap,
        ),
      ),
    );
  }
}
