// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_smartcard_passthrough_qemu_vd_agent_clip_board.dart';
import 'domain_devices_smartcard_passthrough_qemu_vd_agent_mouse.dart';

class const DomainDevicesSmartcardPassthroughQemuVdAgent({
  final pulumi.Input<DomainDevicesSmartcardPassthroughQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesSmartcardPassthroughQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthroughQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesSmartcardPassthroughQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesSmartcardPassthroughQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
