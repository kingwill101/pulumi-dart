// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_client_permissions.dart';

class const ConfigClient({
  /// (Output)
  /// API key that can be used when making requests for this project.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? apiKey,

  /// (Output)
  /// Firebase subdomain.
  final pulumi.Input<String?>? firebaseSubdomain,

  /// Configuration related to restricting a user's ability to affect their account.
  /// Structure is documented below.
  final pulumi.Input<ConfigClientPermissions?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'firebaseSubdomain': ?firebaseSubdomain,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigClientPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      firebaseSubdomain: pulumi.decodeOptionalInput(
        map['firebaseSubdomain'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        ConfigClientPermissions.fromMap,
      ),
    );
  }
}
