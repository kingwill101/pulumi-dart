// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesStudioStudioReference({
  /// Required. The ID of the datasource.
  required final pulumi.Input<String> datasourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'datasourceId': datasourceId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceId: pulumi.decodeInput(
        map['datasourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
