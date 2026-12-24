// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessPolicyMfaConfig({
  /// Lists the MFA methods that users can authenticate with.
  final pulumi.Input<List<String>?>? allowedAuthenticators,

  /// Indicates whether to disable MFA for this resource. This option is available at the application and policy level.
  final pulumi.Input<bool?>? mfaDisabled,

  /// Defines the duration of an MFA session. Must be in minutes (m) or hours (h). Minimum: 0m. Maximum: 720h (30 days). Examples:`5m` or `24h`.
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
