// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesCatalogGlueIcebergCatalog({
  /// The catalog ID of Glue.
  required final pulumi.Input<String> glueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'glueId': glueId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(glueId: pulumi.decodeInput(map['glueId'], pulumi.decodeString));
  }
}
