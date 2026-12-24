// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_type_extension_options_resource_creation_begin_response.dart';

/// The extension options.
class const ResourceTypeRegistrationPropertiesExtensionOptionsResponse({
  /// Resource creation begin.
  final pulumi.Input<
    ResourceTypeExtensionOptionsResourceCreationBeginResponse?
  >?
  resourceCreationBegin,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceCreationBegin':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceTypeExtensionOptionsResourceCreationBeginResponse,
            Map<String, dynamic>
          >(resourceCreationBegin, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceCreationBegin: pulumi.decodeOptionalObjectInput(
        map['resourceCreationBegin'],
        ResourceTypeExtensionOptionsResourceCreationBeginResponse.fromMap,
      ),
    );
  }
}
