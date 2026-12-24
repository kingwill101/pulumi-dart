// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkloadComplianceStatus({
  /// Number of current orgPolicy violations which are acknowledged.
  final pulumi.Input<List<int>?>? acknowledgedViolationCounts,

  /// Number of current orgPolicy violations which are not acknowledged.
  final pulumi.Input<List<int>?>? activeViolationCounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgedViolationCounts': ?acknowledgedViolationCounts,
      'activeViolationCounts': ?activeViolationCounts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgedViolationCounts: pulumi.decodeOptionalInput(
        map['acknowledgedViolationCounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      activeViolationCounts: pulumi.decodeOptionalInput(
        map['activeViolationCounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
