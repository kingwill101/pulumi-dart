// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkgroupConfigurationEngineVersion({
  /// The engine version on which the query runs. If `selectedEngineVersion` is set to `AUTO`, the effective engine version is chosen by Athena.
  final pulumi.Input<String?>? effectiveEngineVersion,

  /// Requested engine version. Defaults to `AUTO`.
  final pulumi.Input<String?>? selectedEngineVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effectiveEngineVersion': ?effectiveEngineVersion,
      'selectedEngineVersion': ?selectedEngineVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effectiveEngineVersion: pulumi.decodeOptionalInput(
        map['effectiveEngineVersion'],
        pulumi.decodeString,
      ),
      selectedEngineVersion: pulumi.decodeOptionalInput(
        map['selectedEngineVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
