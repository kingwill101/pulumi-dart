// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_rng_backend_egd_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_rng_backend_egd_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesRngBackendEgdSourceQemuVdAgent({
  final pulumi.Input<DomainDevicesRngBackendEgdSourceQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesRngBackendEgdSourceQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngBackendEgdSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesRngBackendEgdSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesRngBackendEgdSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesRngBackendEgdSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
