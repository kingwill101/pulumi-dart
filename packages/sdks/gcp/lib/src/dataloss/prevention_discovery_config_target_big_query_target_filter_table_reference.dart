// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetBigQueryTargetFilterTableReference({
  /// Dataset ID of the table.
  required final pulumi.Input<String> datasetId,

  /// The Google Cloud project ID of the project containing the table.
  /// If omitted, the project ID is inferred from the parent project.
  /// This field is required if the parent resource is an organization.
  final pulumi.Input<String?>? projectId,

  /// Name of the table.
  required final pulumi.Input<String> tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'projectId': ?projectId,
      'tableId': tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeInput(map['tableId'], pulumi.decodeString),
    );
  }
}
