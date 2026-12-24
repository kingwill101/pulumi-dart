// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_authenticated_origin_pulls_settings_authenticated_origin_pulls_settings_args_doc}
/// The set of arguments for AuthenticatedOriginPullsSettings.
/// {@endtemplate}
/// {@macro pulumi_index_authenticated_origin_pulls_settings_authenticated_origin_pulls_settings_args_doc}
class const AuthenticatedOriginPullsSettingsArgs({
  /// Indicates whether zone-level authenticated origin pulls is enabled.
  required final pulumi.Input<bool> enabled,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
