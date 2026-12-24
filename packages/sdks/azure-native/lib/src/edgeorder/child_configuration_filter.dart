// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hierarchy_information.dart';

/// Child configuration filter.
class const ChildConfigurationFilter({
  /// Filter to fetch all child configurations belonging to the given list of configuration types.
  final pulumi.Input<List<dynamic>?>? childConfigurationTypes,

  /// The list of child configuration hierarchy customer wants to filter for the given configuration.
  final pulumi.Input<List<HierarchyInformation>?>? hierarchyInformations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childConfigurationTypes': ?childConfigurationTypes,
      'hierarchyInformations':
          ?pulumi.Input.mapOptionalInputValue<
            List<HierarchyInformation>,
            List<Map<String, dynamic>>
          >(
            hierarchyInformations,
            (value) =>
                pulumi.Input.encodeList<
                  HierarchyInformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childConfigurationTypes: pulumi.decodeOptionalInput(
        map['childConfigurationTypes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      hierarchyInformations: pulumi.decodeOptionalInput(
        map['hierarchyInformations'],
        (value) => pulumi.decodeObjectList(value, HierarchyInformation.fromMap),
      ),
    );
  }
}
