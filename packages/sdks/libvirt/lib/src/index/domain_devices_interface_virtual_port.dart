// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_virtual_port_params.dart';

class const DomainDevicesInterfaceVirtualPort({
  /// Contains parameters settings for the virtual port.
  final pulumi.Input<DomainDevicesInterfaceVirtualPortParams?>? params,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'params':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceVirtualPortParams,
            Map<String, dynamic>
          >(params, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      params: pulumi.decodeOptionalObjectInput(
        map['params'],
        DomainDevicesInterfaceVirtualPortParams.fromMap,
      ),
    );
  }
}
