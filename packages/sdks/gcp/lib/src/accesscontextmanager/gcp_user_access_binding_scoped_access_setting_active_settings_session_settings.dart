// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GcpUserAccessBindingScopedAccessSettingActiveSettingsSessionSettings({
  /// Optional. How long a user is allowed to take between actions before a new access token must be issued. Only set for Google Cloud apps.
  final pulumi.Input<String?>? maxInactivity,

  /// Optional. The session length. Setting this field to zero is equal to disabling session. Also can set infinite session by flipping the enabled bit to false below. If useOidcMaxAge is true, for OIDC apps, the session length will be the minimum of this field and OIDC maxAge param.
  /// If this field is set to zero, `sessionLengthEnabled` must be set to false or left unset.
  final pulumi.Input<String?>? sessionLength,

  /// Optional. This field enables or disables Google Cloud session length. When false, all fields set above will be disregarded and the session length is basically infinite.
  /// If `sessionLength` is set to zero, this field must be false.
  final pulumi.Input<bool?>? sessionLengthEnabled,

  /// Optional. The session challenges proposed to users when the Google Cloud session length is up.
  /// Possible values are: `LOGIN`, `SECURITY_KEY`, `PASSWORD`.
  final pulumi.Input<String?>? sessionReauthMethod,

  /// Optional. Only useful for OIDC apps. When false, the OIDC maxAge param, if passed in the authentication request will be ignored. When true, the re-auth period will be the minimum of the sessionLength field and the maxAge OIDC param.
  final pulumi.Input<bool?>? useOidcMaxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInactivity': ?maxInactivity,
      'sessionLength': ?sessionLength,
      'sessionLengthEnabled': ?sessionLengthEnabled,
      'sessionReauthMethod': ?sessionReauthMethod,
      'useOidcMaxAge': ?useOidcMaxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInactivity: pulumi.decodeOptionalInput(
        map['maxInactivity'],
        pulumi.decodeString,
      ),
      sessionLength: pulumi.decodeOptionalInput(
        map['sessionLength'],
        pulumi.decodeString,
      ),
      sessionLengthEnabled: pulumi.decodeOptionalInput(
        map['sessionLengthEnabled'],
        pulumi.decodeBool,
      ),
      sessionReauthMethod: pulumi.decodeOptionalInput(
        map['sessionReauthMethod'],
        pulumi.decodeString,
      ),
      useOidcMaxAge: pulumi.decodeOptionalInput(
        map['useOidcMaxAge'],
        pulumi.decodeBool,
      ),
    );
  }
}
