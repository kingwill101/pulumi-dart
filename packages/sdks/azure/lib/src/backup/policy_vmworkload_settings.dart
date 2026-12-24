// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyVMWorkloadSettings({
  /// The compression setting for the VM Workload Backup Policy. Defaults to `false`.
  final pulumi.Input<bool?>? compressionEnabled,

  /// The timezone for the VM Workload Backup Policy. [The possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionEnabled': ?compressionEnabled,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionEnabled: pulumi.decodeOptionalInput(
        map['compressionEnabled'],
        pulumi.decodeBool,
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
