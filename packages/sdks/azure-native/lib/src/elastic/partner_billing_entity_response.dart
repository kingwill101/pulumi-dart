// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Partner Billing details associated with the resource.
class const PartnerBillingEntityResponse({
  /// The Elastic Organization Id.
  final pulumi.Input<String?>? id,

  /// The Elastic Organization Name.
  final pulumi.Input<String?>? name,

  /// Link to the elastic organization page
  final pulumi.Input<String?>? partnerEntityUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'partnerEntityUri': ?partnerEntityUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      partnerEntityUri: pulumi.decodeOptionalInput(
        map['partnerEntityUri'],
        pulumi.decodeString,
      ),
    );
  }
}
