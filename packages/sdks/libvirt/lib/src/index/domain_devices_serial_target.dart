// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_serial_target_model.dart';

class const DomainDevicesSerialTarget({
  /// Sets the model type for the target serial device, defining its emulation characteristics.
  final pulumi.Input<DomainDevicesSerialTargetModel?>? model,

  /// Sets the port number for the target serial device, determining its communication endpoint.
  final pulumi.Input<double?>? port,

  /// Specifies the type of the target serial device, indicating its nature or protocol.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'model':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSerialTargetModel,
            Map<String, dynamic>
          >(model, (value) => value.toMap()),
      'port': ?port,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeOptionalObjectInput(
        map['model'],
        DomainDevicesSerialTargetModel.fromMap,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeNumber),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
