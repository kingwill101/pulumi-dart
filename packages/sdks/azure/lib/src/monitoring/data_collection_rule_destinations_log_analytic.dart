// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataCollectionRuleDestinationsLogAnalytic({
  /// The name which should be used for this destination. This name should be unique across all destinations regardless of type within the Data Collection Rule.
  required final pulumi.Input<String> name,

  /// The ID of a Log Analytic Workspace resource.
  required final pulumi.Input<String> workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'workspaceResourceId': workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      workspaceResourceId: pulumi.decodeInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
