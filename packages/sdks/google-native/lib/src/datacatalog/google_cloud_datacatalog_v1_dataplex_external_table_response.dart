// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// External table registered by Dataplex. Dataplex publishes data discovered from an asset into multiple other systems (BigQuery, DPMS) in form of tables. We call them "external tables". External tables are also synced into the Data Catalog. This message contains pointers to those external tables (fully qualified name, resource name et cetera) within the Data Catalog.
class const GoogleCloudDatacatalogV1DataplexExternalTableResponse({
  /// Name of the Data Catalog entry representing the external table.
  required final pulumi.Input<String> dataCatalogEntry,

  /// Fully qualified name (FQN) of the external table.
  required final pulumi.Input<String> fullyQualifiedName,

  /// Google Cloud resource name of the external table.
  required final pulumi.Input<String> googleCloudResource,

  /// Service in which the external table is registered.
  required final pulumi.Input<String> system,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCatalogEntry': dataCatalogEntry,
      'fullyQualifiedName': fullyQualifiedName,
      'googleCloudResource': googleCloudResource,
      'system': system,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCatalogEntry: pulumi.decodeInput(
        map['dataCatalogEntry'],
        pulumi.decodeString,
      ),
      fullyQualifiedName: pulumi.decodeInput(
        map['fullyQualifiedName'],
        pulumi.decodeString,
      ),
      googleCloudResource: pulumi.decodeInput(
        map['googleCloudResource'],
        pulumi.decodeString,
      ),
      system: pulumi.decodeInput(map['system'], pulumi.decodeString),
    );
  }
}
