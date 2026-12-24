// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FileSystemLifecyclePolicy({
  /// Indicates how long it takes to transition files to the archive storage class. Requires transition_to_ia, Elastic Throughput and General Purpose performance mode. Valid values: `AFTER_1_DAY`, `AFTER_7_DAYS`, `AFTER_14_DAYS`, `AFTER_30_DAYS`, `AFTER_60_DAYS`, `AFTER_90_DAYS`, `AFTER_180_DAYS`, `AFTER_270_DAYS`, or `AFTER_365_DAYS`.
  final pulumi.Input<String?>? transitionToArchive,

  /// Indicates how long it takes to transition files to the IA storage class. Valid values: `AFTER_1_DAY`, `AFTER_7_DAYS`, `AFTER_14_DAYS`, `AFTER_30_DAYS`, `AFTER_60_DAYS`, `AFTER_90_DAYS`, `AFTER_180_DAYS`, `AFTER_270_DAYS`, or `AFTER_365_DAYS`.
  final pulumi.Input<String?>? transitionToIa,

  /// Describes the policy used to transition a file from infequent access storage to primary storage. Valid values: `AFTER_1_ACCESS`.
  final pulumi.Input<String?>? transitionToPrimaryStorageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transitionToArchive': ?transitionToArchive,
      'transitionToIa': ?transitionToIa,
      'transitionToPrimaryStorageClass': ?transitionToPrimaryStorageClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transitionToArchive: pulumi.decodeOptionalInput(
        map['transitionToArchive'],
        pulumi.decodeString,
      ),
      transitionToIa: pulumi.decodeOptionalInput(
        map['transitionToIa'],
        pulumi.decodeString,
      ),
      transitionToPrimaryStorageClass: pulumi.decodeOptionalInput(
        map['transitionToPrimaryStorageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
