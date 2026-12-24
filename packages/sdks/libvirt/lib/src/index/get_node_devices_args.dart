// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_node_devices_get_node_devices_args_doc}
/// Arguments for getNodeDevices.
/// {@endtemplate}
/// {@macro pulumi_index_get_node_devices_get_node_devices_args_doc}
class const GetNodeDevicesArgs({final pulumi.Input<String?>? capability}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capability': ?capability};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capability: pulumi.decodeOptionalInput(
        map['capability'],
        pulumi.decodeString,
      ),
    );
  }
}
