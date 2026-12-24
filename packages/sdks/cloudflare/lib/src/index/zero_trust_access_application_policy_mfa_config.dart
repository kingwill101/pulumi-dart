// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationPolicyMfaConfig({
  /// The authenticators allowed for MFA.
  /// Available values: "totp", "biometrics", "security*key", "piv*key", "ssh*fido2*key".
  final pulumi.Input<List<String>?>? allowedAuthenticators,

  /// Whether MFA is disabled for this policy.
  final pulumi.Input<bool?>? mfaDisabled,

  /// How often a user will be forced to re-authenticate with MFA.
  final pulumi.Input<String?>? sessionDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAuthenticators': ?allowedAuthenticators,
      'mfaDisabled': ?mfaDisabled,
      'sessionDuration': ?sessionDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAuthenticators: pulumi.decodeOptionalInput(
        map['allowedAuthenticators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mfaDisabled: pulumi.decodeOptionalInput(
        map['mfaDisabled'],
        pulumi.decodeBool,
      ),
      sessionDuration: pulumi.decodeOptionalInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
