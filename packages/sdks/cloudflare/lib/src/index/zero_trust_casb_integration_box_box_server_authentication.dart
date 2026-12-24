// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbIntegrationBoxBoxServerAuthentication({
  /// Box Enterprise ID from Admin Console &gt; Accounts & Billing.
  required final pulumi.Input<String> enterpriseId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enterpriseId': enterpriseId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enterpriseId: pulumi.decodeInput(
        map['enterpriseId'],
        pulumi.decodeString,
      ),
    );
  }
}
