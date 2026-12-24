// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_redir_dev_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_redir_dev_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesRedirDevSourceQemuVdAgent({
  final pulumi.Input<DomainDevicesRedirDevSourceQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesRedirDevSourceQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRedirDevSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRedirDevSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesRedirDevSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesRedirDevSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
