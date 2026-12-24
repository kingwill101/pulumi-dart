// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMachineTypesMachineTypeBundledLocalSsd({
  /// (Beta) The default disk interface if the interface is not specified.
  required final pulumi.Input<String> defaultInterface,

  /// (Beta) The number of partitions.
  required final pulumi.Input<int> partitionCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultInterface': defaultInterface,
      'partitionCount': partitionCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultInterface: pulumi.decodeInput(
        map['defaultInterface'],
        pulumi.decodeString,
      ),
      partitionCount: pulumi.decodeInput(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
