// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_port_group_virtual_port_params.dart';

class const NetworkPortGroupVirtualPort({
  /// Defines parameters for the virtual port in the port group.
  final pulumi.Input<NetworkPortGroupVirtualPortParams?>? params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPortParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        NetworkPortGroupVirtualPortParams.fromMap,
      ),
    );
  }
}
