// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_type_extension_options_resource_creation_begin.dart';

/// The extension options.
class const ResourceTypeRegistrationPropertiesExtensionOptions({
  /// Resource creation begin.
  final pulumi.Input<ResourceTypeExtensionOptionsResourceCreationBegin?>?
  resourceCreationBegin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceCreationBegin':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeExtensionOptionsResourceCreationBegin,
            Map<String, dynamic>
          >(resourceCreationBegin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceCreationBegin: pulumi.decodeOptionalObjectInput(
        map['resourceCreationBegin'],
        ResourceTypeExtensionOptionsResourceCreationBegin.fromMap,
      ),
    );
  }
}
