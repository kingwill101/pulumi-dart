// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetastoreFederationBackendMetastore({
  /// The type of the backend metastore.
  /// Possible values are: `METASTORE_TYPE_UNSPECIFIED`, `DATAPROC_METASTORE`, `BIGQUERY`.
  required final pulumi.Input<String> metastoreType,

  /// The relative resource name of the metastore that is being federated. The formats of the relative resource names for the currently supported metastores are listed below: Dataplex: projects/{projectId}/locations/{location}/lakes/{lake_id} BigQuery: projects/{projectId} Dataproc Metastore: projects/{projectId}/locations/{location}/services/{serviceId}
  required final pulumi.Input<String> name,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metastoreType': metastoreType,
      'name': name,
      'rank': rank,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metastoreType: pulumi.decodeInput(
        map['metastoreType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeInput(map['rank'], pulumi.decodeString),
    );
  }
}
