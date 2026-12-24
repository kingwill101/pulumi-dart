// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_reservations_source_qemu_vd_agent_clip_board.dart';
import 'domain_os_nv_ram_source_reservations_source_qemu_vd_agent_mouse.dart';

class const DomainOsNvRamSourceReservationsSourceQemuVdAgent({
  final pulumi.Input<
    DomainOsNvRamSourceReservationsSourceQemuVdAgentClipBoard?
  >?
  clipBoard,
  final pulumi.Input<DomainOsNvRamSourceReservationsSourceQemuVdAgentMouse?>?
  mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceReservationsSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainOsNvRamSourceReservationsSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainOsNvRamSourceReservationsSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
