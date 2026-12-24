// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_smartcard_passthrough_pipe_sec_label.dart';

class const DomainDevicesSmartcardPassthroughPipe({
  /// Sets the path for the pipe source in the EGD backend.
  required final pulumi.Input<String> path,

  /// Configures security label settings for the pipe source in the EGD backend.
  final pulumi.Input<List<DomainDevicesSmartcardPassthroughPipeSecLabel>?>?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesSmartcardPassthroughPipeSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesSmartcardPassthroughPipeSecLabel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      secLabels: pulumi.decodeOptionalInput(
        map['secLabels'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesSmartcardPassthroughPipeSecLabel.fromMap,
        ),
      ),
    );
  }
}
