// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqPropertyGraphReference({
  /// Required. The dataset that the property graph belongs to.
  required final pulumi.Input<String> datasetId,

  /// Required. The project that the property graph belongs to.
  required final pulumi.Input<String> projectId,

  /// Required. The property graph ID.
  required final pulumi.Input<String> propertyGraphId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetId': datasetId,
      'projectId': projectId,
      'propertyGraphId': propertyGraphId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      propertyGraphId: pulumi.decodeInput(
        map['propertyGraphId'],
        pulumi.decodeString,
      ),
    );
  }
}
