// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_vhost_user_pty_sec_label.dart';

class const DomainDevicesDiskBackingStoreSourceVhostUserPty({
  /// Sets the path for the PTY source in the EGD backend.
  required final pulumi.Input<String> path,

  /// This field configures the security label for the Pseudo TTY device, enabling security controls over access.
  final pulumi.Input<
    List<DomainDevicesDiskBackingStoreSourceVhostUserPtySecLabel>?
  >?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesDiskBackingStoreSourceVhostUserPtySecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesDiskBackingStoreSourceVhostUserPtySecLabel,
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
          DomainDevicesDiskBackingStoreSourceVhostUserPtySecLabel.fromMap,
        ),
      ),
    );
  }
}
