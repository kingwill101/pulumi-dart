// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// UncountedTerminatedPods holds UIDs of Pods that have terminated but haven't been accounted in Job status counters.
class const UncountedTerminatedPodsPatch({
  /// failed holds UIDs of failed Pods.
  final pulumi.Input<List<String>?>? failed,

  /// succeeded holds UIDs of succeeded Pods.
  final pulumi.Input<List<String>?>? succeeded,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'failed': ?failed, 'succeeded': ?succeeded};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failed: pulumi.decodeOptionalInput(
        map['failed'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      succeeded: pulumi.decodeOptionalInput(
        map['succeeded'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
