// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultPolicyMfaConfig({
  /// The authenticators allowed for MFA.
  /// Available values: "totp", "biometrics", "security*key", "piv*key", "ssh*fido2*key".
  required final pulumi.Input<List<String>> allowedAuthenticators,

  /// Whether MFA is disabled for this policy.
  required final pulumi.Input<bool> mfaDisabled,

  /// How often a user will be forced to re-authenticate with MFA.
  required final pulumi.Input<String> sessionDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedAuthenticators': allowedAuthenticators,
      'mfaDisabled': mfaDisabled,
      'sessionDuration': sessionDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedAuthenticators: pulumi.decodeInput(
        map['allowedAuthenticators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mfaDisabled: pulumi.decodeInput(map['mfaDisabled'], pulumi.decodeBool),
      sessionDuration: pulumi.decodeInput(
        map['sessionDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
