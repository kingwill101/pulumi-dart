// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_tpm_backend_external_source_qemu_vd_agent_clip_board.dart';
import 'domain_devices_tpm_backend_external_source_qemu_vd_agent_mouse.dart';

class const DomainDevicesTpmBackendExternalSourceQemuVdAgent({
  final pulumi.Input<
    DomainDevicesTpmBackendExternalSourceQemuVdAgentClipBoard?
  >?
  clipBoard,
  final pulumi.Input<DomainDevicesTpmBackendExternalSourceQemuVdAgentMouse?>?
  mouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clipBoard':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendExternalSourceQemuVdAgentClipBoard,
            Map<String, dynamic>
          >(clipBoard, (value) => value.toMap()),
      'mouse':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesTpmBackendExternalSourceQemuVdAgentMouse,
            Map<String, dynamic>
          >(mouse, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clipBoard: pulumi.decodeOptionalObjectInput(
        map['clipBoard'],
        DomainDevicesTpmBackendExternalSourceQemuVdAgentClipBoard.fromMap,
      ),
      mouse: pulumi.decodeOptionalObjectInput(
        map['mouse'],
        DomainDevicesTpmBackendExternalSourceQemuVdAgentMouse.fromMap,
      ),
    );
  }
}
