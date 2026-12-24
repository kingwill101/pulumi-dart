// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogRestIcebergCatalog({
  /// The content of the configuration file containing additional properties for
  /// the REST catalog.
  final pulumi.Input<String?>? properties,

  /// The REST uri.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
