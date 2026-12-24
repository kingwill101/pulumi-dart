// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLogExplorerDatasetsResult({
  /// RFC3339 timestamp recording when the API created this dataset.
  required final pulumi.Input<String> createdAt,

  /// Dataset type name (e.g. `httpRequests`).
  required final pulumi.Input<String> dataset,

  /// Unique dataset ID.
  required final pulumi.Input<String> datasetId,

  /// Whether deletion is blocked. Set to `false` before deleting the dataset.
  required final pulumi.Input<bool> deletionProtection,

  /// Whether log ingest is currently active for this dataset.
  required final pulumi.Input<bool> enabled,

  /// Unique dataset ID.
  required final pulumi.Input<String> id,

  /// Public ID of the account or zone that owns this dataset.
  required final pulumi.Input<String> objectId,

  /// Whether this dataset belongs to an account or a zone.
  /// Available values: "account", "zone".
  required final pulumi.Input<String> objectType,

  /// RFC3339 timestamp recording when the API last updated this dataset.
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'dataset': dataset,
      'datasetId': datasetId,
      'deletionProtection': deletionProtection,
      'enabled': enabled,
      'id': id,
      'objectId': objectId,
      'objectType': objectType,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      deletionProtection: pulumi.decodeInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
