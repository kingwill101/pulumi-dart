// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferenceSchemaFilter({
  /// Required. The field to filter on.
  final pulumi.Input<String?>? field,

  /// Optional. The type of filter present on a datasource, such as ALWAYS_FILTER.
  final pulumi.Input<String?>? type,

  /// Optional. The value for the field to filter on.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'field': ?field, 'type': ?type, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeOptionalInput(map['field'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
