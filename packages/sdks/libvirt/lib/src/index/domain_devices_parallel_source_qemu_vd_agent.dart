// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_parallel_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_parallel_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesParallelSourceQemuVdAgent({
  final pulumi.Input<DomainDevicesParallelSourceQemuVdAgentClipBoard?>?
  clipBoard,
  final pulumi.Input<DomainDevicesParallelSourceQemuVdAgentMouse?>? mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesParallelSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesParallelSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesParallelSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
