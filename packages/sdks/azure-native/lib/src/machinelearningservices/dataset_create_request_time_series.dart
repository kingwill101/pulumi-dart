// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatasetCreateRequestTimeSeries({
  /// Column name to be used as CoarseGrainTimestamp. Can only be used if 'fineGrainTimestamp' is specified and cannot be same as 'fineGrainTimestamp'.
  final pulumi.Input<String?>? coarseGrainTimestamp,

  /// Column name to be used as FineGrainTimestamp
  final pulumi.Input<String?>? fineGrainTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coarseGrainTimestamp': ?coarseGrainTimestamp,
      'fineGrainTimestamp': ?fineGrainTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coarseGrainTimestamp: pulumi.decodeOptionalInput(
        map['coarseGrainTimestamp'],
        pulumi.decodeString,
      ),
      fineGrainTimestamp: pulumi.decodeOptionalInput(
        map['fineGrainTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
