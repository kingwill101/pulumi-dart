// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_type_registration_properties.dart';

/// Concrete proxy resource types can be created by aliasing this type using a specific property type.
class ResourceTypeRegistration {
  /// Resource type registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  final pulumi.Input<dynamic>? kind;
  final pulumi.Input<ResourceTypeRegistrationProperties?>? properties;

  /// Creates a new [ResourceTypeRegistration].
  /// [kind] Resource type registration kind. This Metadata is also used by portal/tooling/etc to render different UX experiences for resources of the same type.
  /// [properties] Optional.
  new({pulumi.Input<dynamic>? kind, this.properties})
    : kind = kind ?? pulumi.Input.fromValue('Managed');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': ?kind,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeRegistrationProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ResourceTypeRegistrationProperties.fromMap,
      ),
    );
  }
}
