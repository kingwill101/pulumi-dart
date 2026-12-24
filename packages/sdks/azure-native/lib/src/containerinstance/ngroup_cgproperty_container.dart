// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ngroup_cgproperty_container_properties.dart';

/// Container properties that can be provided with NGroups object.
class const NGroupCGPropertyContainer({
  /// container name
  final pulumi.Input<String?>? name,

  /// container properties
  final pulumi.Input<NGroupCGPropertyContainerProperties?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NGroupCGPropertyContainerProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NGroupCGPropertyContainerProperties.fromMap,
      ),
    );
  }
}
