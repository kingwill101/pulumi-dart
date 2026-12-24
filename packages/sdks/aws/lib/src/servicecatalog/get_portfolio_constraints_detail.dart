// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPortfolioConstraintsDetail({
  /// Identifier of the constraint.
  required final pulumi.Input<String> constraintId,

  /// Description of the constraint.
  required final pulumi.Input<String> description,
  required final pulumi.Input<String> owner,

  /// Portfolio identifier.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> portfolioId,

  /// Product identifier.
  required final pulumi.Input<String> productId,

  /// Type of constraint. Valid values are `LAUNCH`, `NOTIFICATION`, `STACKSET`, and `TEMPLATE`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'constraintId': constraintId,
      'description': description,
      'owner': owner,
      'portfolioId': portfolioId,
      'productId': productId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      constraintId: pulumi.decodeInput(
        map['constraintId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
      portfolioId: pulumi.decodeInput(map['portfolioId'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
