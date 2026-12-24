// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_application_oauth_configuration_dynamic_client_registration.dart';
import 'access_application_oauth_configuration_grant.dart';

class const AccessApplicationOauthConfiguration({
  /// Settings for OAuth dynamic client registration.
  final pulumi.Input<
    AccessApplicationOauthConfigurationDynamicClientRegistration?
  >?
  dynamicClientRegistration,

  /// Whether the OAuth configuration is enabled for this application. When set to `false`, Access will not handle OAuth for this application. Defaults to `true` if omitted.
  final pulumi.Input<bool?>? enabled,

  /// Settings for OAuth grant behavior.
  final pulumi.Input<AccessApplicationOauthConfigurationGrant?>? grant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicClientRegistration':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationOauthConfigurationDynamicClientRegistration,
            Map<String, dynamic>
          >(dynamicClientRegistration, (value) => value.toMap()),
      'enabled': ?enabled,
      'grant':
          ?pulumi.Input.mapOptionalInputValue<
            AccessApplicationOauthConfigurationGrant,
            Map<String, dynamic>
          >(grant, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicClientRegistration: pulumi.decodeOptionalObjectInput(
        map['dynamicClientRegistration'],
        AccessApplicationOauthConfigurationDynamicClientRegistration.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      grant: pulumi.decodeOptionalObjectInput(
        map['grant'],
        AccessApplicationOauthConfigurationGrant.fromMap,
      ),
    );
  }
}
