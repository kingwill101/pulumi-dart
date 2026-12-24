// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes authentication configuration when Web-Security-Scanner service account is added in Identity-Aware-Proxy (IAP) access policies.
class const IapTestServiceAccountInfoResponseWebsecurityscannerV1beta({
  /// Describes OAuth2 Client ID of resources protected by Identity-Aware-Proxy(IAP).
  required final pulumi.Input<String> targetAudienceClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetAudienceClientId': targetAudienceClientId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetAudienceClientId: pulumi.decodeInput(
        map['targetAudienceClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
