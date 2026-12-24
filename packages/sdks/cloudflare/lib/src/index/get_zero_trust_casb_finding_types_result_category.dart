// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustCasbFindingTypesResultCategory({
  /// The type of the observation.
  /// Available values: "Issue", "Insight", "Activity".
  required final pulumi.Input<String> observation,

  /// The product category.
  /// Available values: "SaaS", "Cloud".
  required final pulumi.Input<String> product,

  /// The type of the finding category.
  /// Available values: "Content", "Posture".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'observation': observation,
      'product': product,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      observation: pulumi.decodeInput(map['observation'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
