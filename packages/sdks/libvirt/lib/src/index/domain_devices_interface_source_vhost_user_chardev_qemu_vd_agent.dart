// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_interface_source_vhost_user_chardev_qemu_vd_agent_clip_board.dart';
import 'domain_devices_interface_source_vhost_user_chardev_qemu_vd_agent_mouse.dart';

class const DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgent({
  final pulumi.Input<
    DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgentClipBoard?
  >?
  clipBoard,
  final pulumi.Input<
    DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgentMouse?
  >?
  mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgentClipBoard
            .fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesInterfaceSourceVhostUserChardevQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
