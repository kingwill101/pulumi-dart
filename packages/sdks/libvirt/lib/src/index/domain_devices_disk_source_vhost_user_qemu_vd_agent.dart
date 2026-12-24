// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_source_vhost_user_qemu_vd_agent_clip_board.dart';
import 'domain_devices_disk_source_vhost_user_qemu_vd_agent_mouse.dart';

class const DomainDevicesDiskSourceVhostUserQemuVdAgent({
  final pulumi.Input<DomainDevicesDiskSourceVhostUserQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesDiskSourceVhostUserQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceVhostUserQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskSourceVhostUserQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesDiskSourceVhostUserQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesDiskSourceVhostUserQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
