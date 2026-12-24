// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional settings for a Managed Identity that is assigned to the Session pool.
class ManagedIdentitySettingResponse {
  /// The resource ID of a user-assigned managed identity that is assigned to the Session Pool, or 'system' for system-assigned identity.
  final pulumi.Input<String> identity;

  /// Use to select the lifecycle stages of a Session Pool during which the Managed Identity should be available.
  final pulumi.Input<String?>? lifecycle;

  /// Creates a new [ManagedIdentitySettingResponse].
  /// [identity] The resource ID of a user-assigned managed identity that is assigned to the Session Pool, or 'system' for system-assigned identity.
  /// [lifecycle] Use to select the lifecycle stages of a Session Pool during which the Managed Identity should be available.
  new({required this.identity, pulumi.Input<String?>? lifecycle})
    : lifecycle = lifecycle ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identity': identity, 'lifecycle': ?lifecycle};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeInput(map['identity'], pulumi.decodeString),
      lifecycle: pulumi.decodeOptionalInput(
        map['lifecycle'],
        pulumi.decodeString,
      ),
    );
  }
}
