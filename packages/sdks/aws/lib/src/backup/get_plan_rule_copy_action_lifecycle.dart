// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPlanRuleCopyActionLifecycle({
  /// Number of days after creation that a recovery point is moved to cold storage.
  required final pulumi.Input<int> coldStorageAfter,

  /// Number of days after creation that a recovery point is deleted.
  required final pulumi.Input<int> deleteAfter,

  /// Whether the recovery point is transitioned to cold storage for supported resource types.
  required final pulumi.Input<bool> optInToArchiveForSupportedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coldStorageAfter': coldStorageAfter,
      'deleteAfter': deleteAfter,
      'optInToArchiveForSupportedResources':
          optInToArchiveForSupportedResources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coldStorageAfter: pulumi.decodeInput(
        map['coldStorageAfter'],
        pulumi.decodeInt,
      ),
      deleteAfter: pulumi.decodeInput(map['deleteAfter'], pulumi.decodeInt),
      optInToArchiveForSupportedResources: pulumi.decodeInput(
        map['optInToArchiveForSupportedResources'],
        pulumi.decodeBool,
      ),
    );
  }
}
