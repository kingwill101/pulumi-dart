// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_settings_response.dart';

/// Upstream auth settings. If not set, no auth is used for upstream messages.
class const UpstreamAuthSettingsResponse({
  /// Managed identity settings for upstream.
  final pulumi.Input<ManagedIdentitySettingsResponse?>? managedIdentity,

  /// Upstream auth type enum.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentitySettingsResponse,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedIdentity: pulumi.decodeOptionalObjectInput(
        map['managedIdentity'],
        ManagedIdentitySettingsResponse.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
