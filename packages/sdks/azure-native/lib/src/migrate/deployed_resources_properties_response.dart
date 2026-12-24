// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class for deployed resource properties.
class const DeployedResourcesPropertiesResponse({
  /// Gets or sets the context of deployed resources.
  required final pulumi.Input<String> context,

  /// Gets or sets the deployed resource id.
  required final pulumi.Input<String> deployedResourceId,

  /// Gets or sets the deployment timestamp.
  required final pulumi.Input<String> deploymentTimestamp,

  /// Gets or sets the name of deployed resources.
  required final pulumi.Input<String> displayName,

  /// Gets or sets the ID.
  required final pulumi.Input<String> id,

  /// Gets or sets a value indicating whether resources are cleaned up from target.
  required final pulumi.Input<bool> isCleanUpDone,

  /// Gets or sets a value indicating whether scenario is test migration.
  required final pulumi.Input<bool> isTestMigration,

  /// Gets or sets the status of deployed resources.
  required final pulumi.Input<String> status,

  /// Gets or sets the type of deployed resources.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'context': context,
      'deployedResourceId': deployedResourceId,
      'deploymentTimestamp': deploymentTimestamp,
      'displayName': displayName,
      'id': id,
      'isCleanUpDone': isCleanUpDone,
      'isTestMigration': isTestMigration,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      context: pulumi.decodeInput(map['context'], pulumi.decodeString),
      deployedResourceId: pulumi.decodeInput(
        map['deployedResourceId'],
        pulumi.decodeString,
      ),
      deploymentTimestamp: pulumi.decodeInput(
        map['deploymentTimestamp'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      isCleanUpDone: pulumi.decodeInput(
        map['isCleanUpDone'],
        pulumi.decodeBool,
      ),
      isTestMigration: pulumi.decodeInput(
        map['isTestMigration'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
