// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_url_normalization_settings_url_normalization_settings_args_doc}
/// The set of arguments for UrlNormalizationSettings.
/// {@endtemplate}
/// {@macro pulumi_index_url_normalization_settings_url_normalization_settings_args_doc}
class const UrlNormalizationSettingsArgs({
  /// The scope of the URL normalization.
  /// Available values: "incoming", "both", "none".
  required final pulumi.Input<String> scope,

  /// The type of URL normalization performed by Cloudflare.
  /// Available values: "cloudflare", "rfc3986".
  required final pulumi.Input<String> type,

  /// The unique ID of the zone.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'scope': scope, 'type': type, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
