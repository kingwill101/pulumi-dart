// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceFromMachineImageSchedulingOnInstanceStopAction({
  /// If true, the contents of any attached Local SSD disks will be discarded.
  final pulumi.Input<bool?>? discardLocalSsd,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'discardLocalSsd': ?discardLocalSsd};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discardLocalSsd: pulumi.decodeOptionalInput(
        map['discardLocalSsd'],
        pulumi.decodeBool,
      ),
    );
  }
}
