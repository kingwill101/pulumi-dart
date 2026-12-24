// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipRightSchemaPaths({
  /// Required. The ordered list of paths within the table schema.
  required final pulumi.Input<List<String>> paths,

  /// Required. The service-qualified full resource name of the table.
  required final pulumi.Input<String> tableFqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'paths': paths, 'tableFqn': tableFqn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tableFqn: pulumi.decodeInput(map['tableFqn'], pulumi.decodeString),
    );
  }
}
