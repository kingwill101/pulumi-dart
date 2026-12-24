// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_channel_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_channel_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesChannelSourceQemuVdAgent({
  final pulumi.Input<DomainDevicesChannelSourceQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesChannelSourceQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesChannelSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesChannelSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesChannelSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
