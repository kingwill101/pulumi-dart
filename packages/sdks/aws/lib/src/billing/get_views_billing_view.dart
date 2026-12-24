// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetViewsBillingView({
  /// ARN of the billing view.
  required final pulumi.Input<String> arn,

  /// Type of the billing view.
  required final pulumi.Input<String> billingViewType,

  /// Description of the billing view.
  required final pulumi.Input<String> description,

  /// Name of the billing view.
  required final pulumi.Input<String> name,

  /// Account ID of the billing view owner.
  required final pulumi.Input<String> ownerAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'billingViewType': billingViewType,
      'description': description,
      'name': name,
      'ownerAccountId': ownerAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      billingViewType: pulumi.decodeInput(
        map['billingViewType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
