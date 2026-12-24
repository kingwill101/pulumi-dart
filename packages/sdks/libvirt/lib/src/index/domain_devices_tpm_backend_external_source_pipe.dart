// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_tpm_backend_external_source_pipe_sec_label.dart';

class const DomainDevicesTpmBackendExternalSourcePipe({
  /// Sets the path for the pipe source in the EGD backend.
  required final pulumi.Input<String> path,

  /// Configures security label settings for the pipe source in the EGD backend.
  final pulumi.Input<List<DomainDevicesTpmBackendExternalSourcePipeSecLabel>?>?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesTpmBackendExternalSourcePipeSecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesTpmBackendExternalSourcePipeSecLabel,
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
          DomainDevicesTpmBackendExternalSourcePipeSecLabel.fromMap,
        ),
      ),
    );
  }
}
