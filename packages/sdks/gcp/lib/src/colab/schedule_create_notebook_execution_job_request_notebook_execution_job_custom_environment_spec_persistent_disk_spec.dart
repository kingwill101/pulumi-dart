// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpecPersistentDiskSpec({
  /// Size in GB of the disk (default is 100GB).
  final pulumi.Input<String?>? diskSizeGb,

  /// Type of the disk (default is "pd-standard"). Valid values: "pd-ssd" (Persistent Disk Solid State Drive) "pd-standard" (Persistent Disk Hard Disk Drive) "pd-balanced" (Balanced Persistent Disk) "pd-extreme" (Extreme Persistent Disk)
  final pulumi.Input<String?>? diskType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskSizeGb': ?diskSizeGb, 'diskType': ?diskType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
    );
  }
}
