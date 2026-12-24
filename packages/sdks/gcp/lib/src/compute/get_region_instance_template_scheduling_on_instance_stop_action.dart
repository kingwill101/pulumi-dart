// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionInstanceTemplateSchedulingOnInstanceStopAction({
  /// If true, the contents of any attached Local SSD disks will be discarded.
  required final pulumi.Input<bool> discardLocalSsd,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'discardLocalSsd': discardLocalSsd};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      discardLocalSsd: pulumi.decodeInput(
        map['discardLocalSsd'],
        pulumi.decodeBool,
      ),
    );
  }
}
