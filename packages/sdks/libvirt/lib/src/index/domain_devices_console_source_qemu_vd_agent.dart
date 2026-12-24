// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_console_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_console_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesConsoleSourceQemuVdAgent({
  final pulumi.Input<DomainDevicesConsoleSourceQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesConsoleSourceQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesConsoleSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesConsoleSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesConsoleSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
