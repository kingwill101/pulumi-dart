// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustOrganizationMfaConfig({
  /// Lists the MFA methods that users can authenticate with. The `pivKey` and `sshFido2Key` values are supported only for infrastructure applications.
  final pulumi.Input<List<String>?>? allowedAuthenticators,

  /// Allows a user to skip MFA via Authentication Method Reference (AMR) matching when the AMR claim provided by the IdP the user used to authenticate contains "mfa". Must be in minutes (m) or hours (h). Minimum: 0m. Maximum: 720h (30 days).
  final pulumi.Input<String?>? amrMatchingSessionDuration,

  /// Specifies a Cloudflare List of required FIDO2 authenticator device AAGUIDs.
  final pulumi.Input<String?>? requiredAaguids,

  /// Defines the duration of an MFA session. Must be in minutes (m) or hours (h). Minimum: 0m. Maximum: 720h (30 days). Examples:`5m` or `24h`.
  final pulumi.Input<String?>? sessionDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAuthenticators': ?allowedAuthenticators,
      'amrMatchingSessionDuration': ?amrMatchingSessionDuration,
      'requiredAaguids': ?requiredAaguids,
      'sessionDuration': ?sessionDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAuthenticators: pulumi.decodeOptionalInput(
        map['allowedAuthenticators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      amrMatchingSessionDuration: pulumi.decodeOptionalInput(
        map['amrMatchingSessionDuration'],
        pulumi.decodeString,
      ),
      requiredAaguids: pulumi.decodeOptionalInput(
        map['requiredAaguids'],
        pulumi.decodeString,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
