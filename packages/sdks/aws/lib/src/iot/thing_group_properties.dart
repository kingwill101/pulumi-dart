// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'thing_group_properties_attribute_payload.dart';

class const ThingGroupProperties({
  /// The Thing Group attributes. Defined below.
  final pulumi.Input<ThingGroupPropertiesAttributePayload?>? attributePayload,

  /// A description of the Thing Group.
  final pulumi.Input<String?>? description,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributePayload':
          ?pulumi.Input.mapOptionalInputValue<
            ThingGroupPropertiesAttributePayload,
            Map<String, dynamic>
          >(attributePayload, (value) => value.toMap()),
      'description': ?description,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributePayload: pulumi.decodeOptionalObjectInput(
        map['attributePayload'],
        ThingGroupPropertiesAttributePayload.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
    );
  }
}
