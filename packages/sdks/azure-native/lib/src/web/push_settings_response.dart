// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Push settings for the App.
class const PushSettingsResponse({
  /// Gets or sets a JSON string containing a list of dynamic tags that will be evaluated from user claims in the push registration endpoint.
  final pulumi.Input<String?>? dynamicTagsJson,

  /// Resource Id.
  required final pulumi.Input<String> id,

  /// Gets or sets a flag indicating whether the Push endpoint is enabled.
  required final pulumi.Input<bool> isPushEnabled,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Resource Name.
  required final pulumi.Input<String> name,

  /// Gets or sets a JSON string containing a list of tags that are whitelisted for use by the push registration endpoint.
  final pulumi.Input<String?>? tagWhitelistJson,

  /// Gets or sets a JSON string containing a list of tags that require user authentication to be used in the push registration endpoint.
  /// Tags can consist of alphanumeric characters and the following:
  /// '_', '@', '#', '.', ':', '-'.
  /// Validation should be performed at the PushRequestHandler.
  final pulumi.Input<String?>? tagsRequiringAuth,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicTagsJson': ?dynamicTagsJson,
      'id': id,
      'isPushEnabled': isPushEnabled,
      'kind': ?kind,
      'name': name,
      'tagWhitelistJson': ?tagWhitelistJson,
      'tagsRequiringAuth': ?tagsRequiringAuth,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicTagsJson: pulumi.decodeOptionalInput(
        map['dynamicTagsJson'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isPushEnabled: pulumi.decodeInput(
        map['isPushEnabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tagWhitelistJson: pulumi.decodeOptionalInput(
        map['tagWhitelistJson'],
        pulumi.decodeString,
      ),
      tagsRequiringAuth: pulumi.decodeOptionalInput(
        map['tagsRequiringAuth'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
