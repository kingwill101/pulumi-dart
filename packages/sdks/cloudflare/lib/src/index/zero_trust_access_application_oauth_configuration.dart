// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_access_application_oauth_configuration_dynamic_client_registration.dart';
import 'zero_trust_access_application_oauth_configuration_grant.dart';

class const ZeroTrustAccessApplicationOauthConfiguration({
  /// Settings for OAuth dynamic client registration.
  final pulumi.Input<
    ZeroTrustAccessApplicationOauthConfigurationDynamicClientRegistration?
  >?
  dynamicClientRegistration,

  /// Whether the OAuth configuration is enabled for this application. When set to `false`, Access will not handle OAuth for this application. Defaults to `true` if omitted.
  final pulumi.Input<bool?>? enabled,

  /// Settings for OAuth grant behavior.
  final pulumi.Input<ZeroTrustAccessApplicationOauthConfigurationGrant?>? grant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dynamicClientRegistration':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationOauthConfigurationDynamicClientRegistration,
            Map<String, dynamic>
          >(dynamicClientRegistration, (value) => value.toMap()),
      'enabled': ?enabled,
      'grant':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustAccessApplicationOauthConfigurationGrant,
            Map<String, dynamic>
          >(grant, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dynamicClientRegistration: pulumi.decodeOptionalObjectInput(
        map['dynamicClientRegistration'],
        ZeroTrustAccessApplicationOauthConfigurationDynamicClientRegistration
            .fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      grant: pulumi.decodeOptionalObjectInput(
        map['grant'],
        ZeroTrustAccessApplicationOauthConfigurationGrant.fromMap,
      ),
    );
  }
}
