// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerPoolScaling({
  /// The total number of instances in manual scaling mode.
  final pulumi.Input<int?>? manualInstanceCount,

  /// The maximum count of instances distributed among revisions based on the specified instance split percentages.
  final pulumi.Input<int?>? maxInstanceCount,

  /// The minimum count of instances distributed among revisions based on the specified instance split percentages.
  final pulumi.Input<int?>? minInstanceCount,

  /// The scaling mode for the worker pool. It defaults to MANUAL.
  /// Possible values are: `AUTOMATIC`, `MANUAL`.
  final pulumi.Input<String?>? scalingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'manualInstanceCount': ?manualInstanceCount,
      'maxInstanceCount': ?maxInstanceCount,
      'minInstanceCount': ?minInstanceCount,
      'scalingMode': ?scalingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      manualInstanceCount: pulumi.decodeOptionalInput(
        map['manualInstanceCount'],
        pulumi.decodeInt,
      ),
      maxInstanceCount: pulumi.decodeOptionalInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      minInstanceCount: pulumi.decodeOptionalInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
      scalingMode: pulumi.decodeOptionalInput(
        map['scalingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
