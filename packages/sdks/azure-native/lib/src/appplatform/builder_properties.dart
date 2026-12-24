// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'buildpacks_group_properties.dart';
import 'stack_properties.dart';

/// KPack Builder properties payload
class const BuilderProperties({
  /// Builder buildpack groups.
  final pulumi.Input<List<BuildpacksGroupProperties>?>? buildpackGroups,

  /// Builder cluster stack property.
  final pulumi.Input<StackProperties?>? stack,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildpackGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<BuildpacksGroupProperties>,
            List<Map<String, dynamic>>
          >(
            buildpackGroups,
            (value) =>
                pulumi.Input.encodeList<
                  BuildpacksGroupProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stack':
          ?pulumi.Input.mapOptionalInputValue<
            StackProperties,
            Map<String, dynamic>
          >(stack, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildpackGroups: pulumi.decodeOptionalInput(
        map['buildpackGroups'],
        (value) =>
            pulumi.decodeObjectList(value, BuildpacksGroupProperties.fromMap),
      ),
      stack: pulumi.decodeOptionalObjectInput(
        map['stack'],
        StackProperties.fromMap,
      ),
    );
  }
}
