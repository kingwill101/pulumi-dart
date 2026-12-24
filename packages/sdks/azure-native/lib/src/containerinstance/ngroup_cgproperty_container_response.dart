// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ngroup_cgproperty_container_properties_response.dart';

/// Container properties that can be provided with NGroups object.
class const NGroupCGPropertyContainerResponse({
  /// container name
  final pulumi.Input<String?>? name,

  /// container properties
  final pulumi.Input<NGroupCGPropertyContainerPropertiesResponse?>? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NGroupCGPropertyContainerPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        NGroupCGPropertyContainerPropertiesResponse.fromMap,
      ),
    );
  }
}
