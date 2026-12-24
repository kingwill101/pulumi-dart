// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudServiceMarketplace({
  /// Specifies the plan ID of the 3rd Party Artifact that is being procured.
  required final pulumi.Input<String> plan,

  /// Specifies the 3rd Party artifact that is being procured.
  required final pulumi.Input<String> product,

  /// Specifies the publisher ID of the 3rd Party Artifact that is being procured.
  required final pulumi.Input<String> publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'plan': plan,
      'product': product,
      'publisher': publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      plan: pulumi.decodeInput(map['plan'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
    );
  }
}
