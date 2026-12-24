// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_compute_get_instance_serial_port_get_instance_serial_port_args_doc}
/// Arguments for getInstanceSerialPort.
/// {@endtemplate}
/// {@macro pulumi_compute_get_instance_serial_port_get_instance_serial_port_args_doc}
class const GetInstanceSerialPortArgs({
  /// The name of the Compute Instance to read output from.
  required final pulumi.Input<String> instance,

  /// The number of the serial port to read output from. Possible values are 1-4.
  ///
  /// - - -
  required final pulumi.Input<int> port,

  /// The project in which the Compute Instance exists. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The zone in which the Compute Instance exists.
  /// If it is not provided, the provider zone is used.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'instance': instance,
      'port': port,
      'project': ?project,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
