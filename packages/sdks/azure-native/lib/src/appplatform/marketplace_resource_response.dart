// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Purchasing 3rd Party product for one Azure Spring Apps instance
class const MarketplaceResourceResponse({
  /// The plan id of the 3rd Party Artifact that is being procured.
  final pulumi.Input<String?>? plan,

  /// The 3rd Party artifact that is being procured.
  final pulumi.Input<String?>? product,

  /// The publisher id of the 3rd Party Artifact that is being bought.
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'plan': ?plan,
      'product': ?product,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plan: pulumi.decodeOptionalInput(map['plan'], pulumi.decodeString),
      product: pulumi.decodeOptionalInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
