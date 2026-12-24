// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_vhost_user_qemu_vd_agent_clip_board.dart';
import 'domain_os_nv_ram_source_vhost_user_qemu_vd_agent_mouse.dart';

class const DomainOsNvRamSourceVhostUserQemuVdAgent({
  final pulumi.Input<DomainOsNvRamSourceVhostUserQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainOsNvRamSourceVhostUserQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceVhostUserQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainOsNvRamSourceVhostUserQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainOsNvRamSourceVhostUserQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
