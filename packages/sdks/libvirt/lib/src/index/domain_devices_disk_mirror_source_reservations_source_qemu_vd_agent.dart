// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_source_reservations_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_disk_mirror_source_reservations_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgent({
  final pulumi.Input<
    DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgentClipBoard?
  >?
  clipBoard,
  final pulumi.Input<
    DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgentMouse?
  >?
  mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgentClipBoard
            .fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesDiskMirrorSourceReservationsSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
