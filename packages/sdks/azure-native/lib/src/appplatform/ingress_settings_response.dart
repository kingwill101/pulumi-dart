// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ingress_settings_response_client_auth.dart';

/// App ingress settings payload.
class const IngressSettingsResponse({
  /// How ingress should communicate with this app backend service.
  final pulumi.Input<String?>? backendProtocol,

  /// Client-Certification Authentication.
  final pulumi.Input<IngressSettingsResponseClientAuth?>? clientAuth,

  /// Ingress read time out in seconds.
  final pulumi.Input<int?>? readTimeoutInSeconds,

  /// Ingress send time out in seconds.
  final pulumi.Input<int?>? sendTimeoutInSeconds,

  /// Type of the affinity, set this to Cookie to enable session affinity.
  final pulumi.Input<String?>? sessionAffinity,

  /// Time in seconds until the cookie expires.
  final pulumi.Input<int?>? sessionCookieMaxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendProtocol': ?backendProtocol,
      'clientAuth':
          ?pulumi.Input.mapOptionalInputValue<
            IngressSettingsResponseClientAuth,
            Map<String, dynamic>
          >(clientAuth, (value) => value.toMap()),
      'readTimeoutInSeconds': ?readTimeoutInSeconds,
      'sendTimeoutInSeconds': ?sendTimeoutInSeconds,
      'sessionAffinity': ?sessionAffinity,
      'sessionCookieMaxAge': ?sessionCookieMaxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendProtocol: pulumi.decodeOptionalInput(
        map['backendProtocol'],
        pulumi.decodeString,
      ),
      clientAuth: pulumi.decodeOptionalObjectInput(
        map['clientAuth'],
        IngressSettingsResponseClientAuth.fromMap,
      ),
      readTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['readTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      sendTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['sendTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      sessionAffinity: pulumi.decodeOptionalInput(
        map['sessionAffinity'],
        pulumi.decodeString,
      ),
      sessionCookieMaxAge: pulumi.decodeOptionalInput(
        map['sessionCookieMaxAge'],
        pulumi.decodeInt,
      ),
    );
  }
}
