// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanRuleCopyActionLifecycle({
  /// Number of days after creation that a recovery point is moved to cold storage.
  final pulumi.Input<int?>? coldStorageAfter,

  /// Number of days after creation that a recovery point is deleted. Must be 90 days greater than `coldStorageAfter`.
  final pulumi.Input<int?>? deleteAfter,

  /// Whether to transition supported resources to archive (cold) storage tier in accordance with your lifecycle settings.
  final pulumi.Input<bool?>? optInToArchiveForSupportedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coldStorageAfter': ?coldStorageAfter,
      'deleteAfter': ?deleteAfter,
      'optInToArchiveForSupportedResources':
          ?optInToArchiveForSupportedResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coldStorageAfter: pulumi.decodeOptionalInput(
        map['coldStorageAfter'],
        pulumi.decodeInt,
      ),
      deleteAfter: pulumi.decodeOptionalInput(
        map['deleteAfter'],
        pulumi.decodeInt,
      ),
      optInToArchiveForSupportedResources: pulumi.decodeOptionalInput(
        map['optInToArchiveForSupportedResources'],
        pulumi.decodeBool,
      ),
    );
  }
}
