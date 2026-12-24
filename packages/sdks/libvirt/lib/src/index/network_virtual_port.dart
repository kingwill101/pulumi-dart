// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_virtual_port_params.dart';

class const NetworkVirtualPort({
  /// Defines parameters for the virtual port in the port group.
  final pulumi.Input<NetworkVirtualPortParams?>? params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkVirtualPortParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        NetworkVirtualPortParams.fromMap,
      ),
    );
  }
}
