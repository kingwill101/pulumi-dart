// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_identity_settings.dart';

/// Upstream auth settings. If not set, no auth is used for upstream messages.
class const UpstreamAuthSettings({
  /// Managed identity settings for upstream.
  final pulumi.Input<ManagedIdentitySettings?>? managedIdentity,

  /// Upstream auth type enum.
  final pulumi.Input<dynamic>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentitySettings,
            Map<String, dynamic>
          >(managedIdentity, (value) => value.toMap()),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedIdentity: pulumi.decodeOptionalObjectInput(
        map['managedIdentity'],
        ManagedIdentitySettings.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
    );
  }
}
