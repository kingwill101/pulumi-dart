// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ResourceModelWithAllowedPropertySetResponsePlan({
  /// A user defined name of the 3rd Party Artifact that is being procured.
  required final pulumi.Input<String> name,

  /// The 3rd Party artifact that is being procured. E.g. NewRelic. Product maps to the OfferID specified for the artifact at the time of Data Market onboarding.
  required final pulumi.Input<String> product,

  /// A publisher provided promotion code as provisioned in Data Market for the said product/artifact.
  final pulumi.Input<String?>? promotionCode,

  /// The publisher of the 3rd Party Artifact that is being bought. E.g. NewRelic
  required final pulumi.Input<String> publisher,

  /// The version of the desired product/artifact.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'product': product,
      'promotionCode': ?promotionCode,
      'publisher': publisher,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      product: pulumi.decodeInput(map['product'], pulumi.decodeString),
      promotionCode: pulumi.decodeOptionalInput(
        map['promotionCode'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeInput(map['publisher'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
