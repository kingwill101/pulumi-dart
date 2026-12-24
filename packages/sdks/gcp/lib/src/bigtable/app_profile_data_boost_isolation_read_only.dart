// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppProfileDataBoostIsolationReadOnly({
  /// The Compute Billing Owner for this Data Boost App Profile.
  /// Possible values are: `HOST_PAYS`.
  required final pulumi.Input<String> computeBillingOwner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'computeBillingOwner': computeBillingOwner};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeBillingOwner: pulumi.decodeInput(
        map['computeBillingOwner'],
        pulumi.decodeString,
      ),
    );
  }
}
