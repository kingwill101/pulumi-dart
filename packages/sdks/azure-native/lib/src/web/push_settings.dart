// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Push settings for the App.
class const PushSettings({
  /// Gets or sets a JSON string containing a list of dynamic tags that will be evaluated from user claims in the push registration endpoint.
  final pulumi.Input<String?>? dynamicTagsJson,

  /// Gets or sets a flag indicating whether the Push endpoint is enabled.
  required final pulumi.Input<bool> isPushEnabled,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Gets or sets a JSON string containing a list of tags that are whitelisted for use by the push registration endpoint.
  final pulumi.Input<String?>? tagWhitelistJson,

  /// Gets or sets a JSON string containing a list of tags that require user authentication to be used in the push registration endpoint.
  /// Tags can consist of alphanumeric characters and the following:
  /// '_', '@', '#', '.', ':', '-'.
  /// Validation should be performed at the PushRequestHandler.
  final pulumi.Input<String?>? tagsRequiringAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicTagsJson': ?dynamicTagsJson,
      'isPushEnabled': isPushEnabled,
      'kind': ?kind,
      'tagWhitelistJson': ?tagWhitelistJson,
      'tagsRequiringAuth': ?tagsRequiringAuth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicTagsJson: pulumi.decodeOptionalInput(
        map['dynamicTagsJson'],
        pulumi.decodeString,
      ),
      isPushEnabled: pulumi.decodeInput(
        map['isPushEnabled'],
        pulumi.decodeBool,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      tagWhitelistJson: pulumi.decodeOptionalInput(
        map['tagWhitelistJson'],
        pulumi.decodeString,
      ),
      tagsRequiringAuth: pulumi.decodeOptionalInput(
        map['tagsRequiringAuth'],
        pulumi.decodeString,
      ),
    );
  }
}
