// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScaleSetPacketCaptureMachineScope({
  /// A list of Virtual Machine Scale Set instance IDs which should be excluded from running Packet Capture, e.g. `["0", "2"]`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? excludeInstanceIds,

  /// A list of Virtual Machine Scale Set instance IDs which should be included for Packet Capture, e.g. `["1", "3"]`. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? includeInstanceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeInstanceIds': ?excludeInstanceIds,
      'includeInstanceIds': ?includeInstanceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeInstanceIds: pulumi.decodeOptionalInput(
        map['excludeInstanceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeInstanceIds: pulumi.decodeOptionalInput(
        map['includeInstanceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
