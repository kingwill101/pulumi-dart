// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_serial_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_serial_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesSerialSourceQemuVdAgent({
  final pulumi.Input<DomainDevicesSerialSourceQemuVdAgentClipBoard?>? clipBoard,
  final pulumi.Input<DomainDevicesSerialSourceQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSerialSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSerialSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesSerialSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesSerialSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
