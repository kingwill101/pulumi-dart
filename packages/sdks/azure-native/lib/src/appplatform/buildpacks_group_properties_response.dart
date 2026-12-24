// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildpack_properties_response.dart';

/// Buildpack group properties of the Builder
class const BuildpacksGroupPropertiesResponse({
  /// Buildpacks in the buildpack group
  final pulumi.Input<List<BuildpackPropertiesResponse>?>? buildpacks,

  /// Buildpack group name
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildpacks':
          ?pulumi.Input.mapOptionalInputValue<
            List<BuildpackPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            buildpacks,
            (value) =>
                pulumi.Input.encodeList<
                  BuildpackPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildpacks: pulumi.decodeOptionalInput(
        map['buildpacks'],
        (value) =>
            pulumi.decodeObjectList(value, BuildpackPropertiesResponse.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
