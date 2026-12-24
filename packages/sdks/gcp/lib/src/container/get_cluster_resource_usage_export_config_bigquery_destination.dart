import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterResourceUsageExportConfigBigqueryDestination({
  /// The ID of a BigQuery Dataset.
  required final pulumi.Input<String> datasetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasetId': datasetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
    );
  }
}
