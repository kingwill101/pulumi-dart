// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details for upgrading vault.
class const UpgradeDetailsResponse({
  /// UTC time at which the upgrade operation has ended.
  required final pulumi.Input<String> endTimeUtc,

  /// UTC time at which the upgrade operation status was last updated.
  required final pulumi.Input<String> lastUpdatedTimeUtc,

  /// Message to the user containing information about the upgrade operation.
  required final pulumi.Input<String> message,

  /// ID of the vault upgrade operation.
  required final pulumi.Input<String> operationId,

  /// Resource ID of the vault before the upgrade.
  required final pulumi.Input<String> previousResourceId,

  /// UTC time at which the upgrade operation has started.
  required final pulumi.Input<String> startTimeUtc,

  /// Status of the vault upgrade operation.
  required final pulumi.Input<String> status,

  /// The way the vault upgrade was triggered.
  required final pulumi.Input<String> triggerType,

  /// Resource ID of the upgraded vault.
  required final pulumi.Input<String> upgradedResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTimeUtc': endTimeUtc,
      'lastUpdatedTimeUtc': lastUpdatedTimeUtc,
      'message': message,
      'operationId': operationId,
      'previousResourceId': previousResourceId,
      'startTimeUtc': startTimeUtc,
      'status': status,
      'triggerType': triggerType,
      'upgradedResourceId': upgradedResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTimeUtc: pulumi.decodeInput(map['endTimeUtc'], pulumi.decodeString),
      lastUpdatedTimeUtc: pulumi.decodeInput(
        map['lastUpdatedTimeUtc'],
        pulumi.decodeString,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      previousResourceId: pulumi.decodeInput(
        map['previousResourceId'],
        pulumi.decodeString,
      ),
      startTimeUtc: pulumi.decodeInput(
        map['startTimeUtc'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
      upgradedResourceId: pulumi.decodeInput(
        map['upgradedResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
