// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CertificateCertificatePolicyLifetimeActionAction({
  /// The Type of action to be performed when the lifetime trigger is triggered. Possible values include `AutoRenew` and `EmailContacts`.
  required final pulumi.Input<String> actionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actionType': actionType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
    );
  }
}
