// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetActionSubscriber({
  /// Address that AWS sends budget notifications to, either an SNS topic or an email.
  required final pulumi.Input<String> address,

  /// Type of notification that AWS sends to a subscriber. Valid values are `SNS` or `EMAIL`.
  required final pulumi.Input<String> subscriptionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'subscriptionType': subscriptionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      subscriptionType: pulumi.decodeInput(
        map['subscriptionType'],
        pulumi.decodeString,
      ),
    );
  }
}
