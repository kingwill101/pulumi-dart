// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how metastore metadata should be integrated with the Data Catalog service.
class const DataCatalogConfigResponseMetastoreV1alpha({
  /// Optional. Defines whether the metastore metadata should be synced to Data Catalog. The default value is to disable syncing metastore metadata to Data Catalog.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool));
  }
}
