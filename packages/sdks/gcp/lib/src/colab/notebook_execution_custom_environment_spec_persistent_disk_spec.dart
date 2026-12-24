// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotebookExecutionCustomEnvironmentSpecPersistentDiskSpec({
  /// The disk size of the runtime in GB. If specified, the diskType must also be specified. The minimum size is 10GB and the maximum is 65536GB.
  final pulumi.Input<String?>? diskSizeGb,

  /// The type of the persistent disk.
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
