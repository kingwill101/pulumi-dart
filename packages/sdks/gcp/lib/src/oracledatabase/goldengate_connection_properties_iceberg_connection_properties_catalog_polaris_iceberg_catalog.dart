// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogPolarisIcebergCatalog({
  /// The Polaris client ID.
  required final pulumi.Input<String> clientId,

  /// The Polaris client secret.
  final pulumi.Input<String?>? clientSecret,

  /// The catalog name within Polaris.
  required final pulumi.Input<String> polarisCatalog,

  /// The Polaris principal role.
  required final pulumi.Input<String> principalRole,

  /// The Polaris uri.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': ?clientSecret,
      'polarisCatalog': polarisCatalog,
      'principalRole': principalRole,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      polarisCatalog: pulumi.decodeInput(
        map['polarisCatalog'],
        pulumi.decodeString,
      ),
      principalRole: pulumi.decodeInput(
        map['principalRole'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
