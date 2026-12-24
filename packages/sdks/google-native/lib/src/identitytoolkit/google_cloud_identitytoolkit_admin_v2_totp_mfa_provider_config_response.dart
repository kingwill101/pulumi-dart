// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// TotpMFAProviderConfig represents the TOTP based MFA provider.
class const GoogleCloudIdentitytoolkitAdminV2TotpMfaProviderConfigResponse({
  /// The allowed number of adjacent intervals that will be used for verification to avoid clock skew.
  required final pulumi.Input<int> adjacentIntervals,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'adjacentIntervals': adjacentIntervals};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adjacentIntervals: pulumi.decodeInput(
        map['adjacentIntervals'],
        pulumi.decodeInt,
      ),
    );
  }
}
