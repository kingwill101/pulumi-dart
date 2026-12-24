// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_reservations_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_disk_mirror_backing_store_source_reservations_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgent({
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgentClipBoard?
  >?
  clipBoard,
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgentMouse?
  >?
  mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgentClipBoard
            .fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesDiskMirrorBackingStoreSourceReservationsSourceQemuVdAgentMouse
            .fromMap,
      ),
    );
  }
}
