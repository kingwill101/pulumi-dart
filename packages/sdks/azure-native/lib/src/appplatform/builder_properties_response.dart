// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildpacks_group_properties_response.dart';
import 'stack_properties_response.dart';

/// KPack Builder properties payload
class const BuilderPropertiesResponse({
  /// Builder buildpack groups.
  final pulumi.Input<List<BuildpacksGroupPropertiesResponse>?>? buildpackGroups,

  /// Builder provision status.
  required final pulumi.Input<String> provisioningState,

  /// Builder cluster stack property.
  final pulumi.Input<StackPropertiesResponse?>? stack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildpackGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<BuildpacksGroupPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            buildpackGroups,
            (value) =>
                pulumi.Input.encodeList<
                  BuildpacksGroupPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'stack':
          ?pulumi.Input.mapOptionalInputValue<
            StackPropertiesResponse,
            Map<String, dynamic>
          >(stack, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildpackGroups: pulumi.decodeOptionalInput(
        map['buildpackGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          BuildpacksGroupPropertiesResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      stack: pulumi.decodeOptionalObjectInput(
        map['stack'],
        StackPropertiesResponse.fromMap,
      ),
    );
  }
}
