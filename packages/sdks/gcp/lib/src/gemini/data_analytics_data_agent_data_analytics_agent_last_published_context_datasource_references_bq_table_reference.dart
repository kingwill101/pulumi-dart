// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBqTableReference({
  /// The dataset that the table belongs to.
  final pulumi.Input<String?>? datasetId,

  /// The project that the table belongs to.
  final pulumi.Input<String?>? projectId,

  /// The table ID.
  final pulumi.Input<String?>? tableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': ?datasetId,
      'projectId': ?projectId,
      'tableId': ?tableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      tableId: pulumi.decodeOptionalInput(map['tableId'], pulumi.decodeString),
    );
  }
}
