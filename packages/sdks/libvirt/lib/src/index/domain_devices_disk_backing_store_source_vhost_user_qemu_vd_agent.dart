// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_vhost_user_qemu_vd_agent_clip_board.dart';
import 'domain_devices_disk_backing_store_source_vhost_user_qemu_vd_agent_mouse.dart';

class const DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgent({
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgentClipBoard?
  >?
  clipBoard,
  final pulumi.Input<
    DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgentMouse?
  >?
  mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgentClipBoard
            .fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesDiskBackingStoreSourceVhostUserQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
