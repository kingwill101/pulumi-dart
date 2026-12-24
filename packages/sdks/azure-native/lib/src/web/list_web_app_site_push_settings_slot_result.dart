// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by listWebAppSitePushSettingsSlot.
class const ListWebAppSitePushSettingsSlotResult({
  /// Gets or sets a JSON string containing a list of dynamic tags that will be evaluated from user claims in the push registration endpoint.
  final String? dynamicTagsJson,

  /// Resource Id.
  final String? id,

  /// Gets or sets a flag indicating whether the Push endpoint is enabled.
  final bool? isPushEnabled,

  /// Kind of resource.
  final String? kind,

  /// Resource Name.
  final String? name,

  /// Gets or sets a JSON string containing a list of tags that are whitelisted for use by the push registration endpoint.
  final String? tagWhitelistJson,

  /// Gets or sets a JSON string containing a list of tags that require user authentication to be used in the push registration endpoint.
  /// Tags can consist of alphanumeric characters and the following:
  /// '_', '@', '#', '.', ':', '-'.
  /// Validation should be performed at the PushRequestHandler.
  final String? tagsRequiringAuth,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicTagsJson': ?dynamicTagsJson,
      'id': ?id,
      'isPushEnabled': ?isPushEnabled,
      'kind': ?kind,
      'name': ?name,
      'tagWhitelistJson': ?tagWhitelistJson,
      'tagsRequiringAuth': ?tagsRequiringAuth,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicTagsJson: pulumi.decodeOptional(
        map['dynamicTagsJson'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      isPushEnabled: pulumi.decodeOptional(
        map['isPushEnabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tagWhitelistJson: pulumi.decodeOptional(
        map['tagWhitelistJson'],
        pulumi.decodeString,
      ),
      tagsRequiringAuth: pulumi.decodeOptional(
        map['tagsRequiringAuth'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
