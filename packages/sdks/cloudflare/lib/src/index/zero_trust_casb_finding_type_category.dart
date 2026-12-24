// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustCasbFindingTypeCategory({
  /// The type of the observation.
  /// Available values: "Issue", "Insight", "Activity".
  final pulumi.Input<String?>? observation,

  /// The product category.
  /// Available values: "SaaS", "Cloud".
  final pulumi.Input<String?>? product,

  /// The type of the finding category.
  /// Available values: "Content", "Posture".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'observation': ?observation,
      'product': ?product,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      observation: pulumi.decodeOptionalInput(
        map['observation'],
        pulumi.decodeString,
      ),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
