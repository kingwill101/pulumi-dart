// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Request Option for processing Cloud AI Document in CW Document.
class const GoogleCloudContentwarehouseV1CloudAIDocumentOption({
  /// If set, only selected entities will be converted to properties.
  final pulumi.Input<Map<String, String>?>?
  customizedEntitiesPropertiesConversions,

  /// Whether to convert all the entities to properties.
  final pulumi.Input<bool?>? enableEntitiesConversions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customizedEntitiesPropertiesConversions':
          ?customizedEntitiesPropertiesConversions,
      'enableEntitiesConversions': ?enableEntitiesConversions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customizedEntitiesPropertiesConversions: pulumi.decodeOptionalInput(
        map['customizedEntitiesPropertiesConversions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableEntitiesConversions: pulumi.decodeOptionalInput(
        map['enableEntitiesConversions'],
        pulumi.decodeBool,
      ),
    );
  }
}
