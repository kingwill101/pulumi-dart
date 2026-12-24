// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_web_web_app_site_push_settings_slot_args_doc}
/// The set of arguments for WebAppSitePushSettingsSlot.
/// {@endtemplate}
/// {@macro pulumi_web_web_app_site_push_settings_slot_args_doc}
class const WebAppSitePushSettingsSlotArgs({
  /// Gets or sets a JSON string containing a list of dynamic tags that will be evaluated from user claims in the push registration endpoint.
  final pulumi.Input<String?>? dynamicTagsJson,

  /// Gets or sets a flag indicating whether the Push endpoint is enabled.
  required final pulumi.Input<bool> isPushEnabled,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Name of the app.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the deployment slot. By default, this API returns the production slot.
  required final pulumi.Input<String> slot,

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
      'name': name,
      'resourceGroupName': resourceGroupName,
      'slot': slot,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      slot: pulumi.decodeInput(map['slot'], pulumi.decodeString),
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
