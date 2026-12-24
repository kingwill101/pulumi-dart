// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustAccessApplicationSaasAppCustomClaimSource({
  /// The name of the IdP claim.
  final pulumi.Input<String?>? name,

  /// A mapping from IdP ID to claim name.
  final pulumi.Input<Map<String, String>?>? nameByIdp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'nameByIdp': ?nameByIdp};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nameByIdp: pulumi.decodeOptionalInput(
        map['nameByIdp'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
