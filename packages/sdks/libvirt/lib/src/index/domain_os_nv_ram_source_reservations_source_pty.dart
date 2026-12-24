// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_reservations_source_pty_sec_label.dart';

class const DomainOsNvRamSourceReservationsSourcePty({
  /// Sets the path for the PTY source in the EGD backend.
  required final pulumi.Input<String> path,

  /// This field configures the security label for the Pseudo TTY device, enabling security controls over access.
  final pulumi.Input<List<DomainOsNvRamSourceReservationsSourcePtySecLabel>?>?
  secLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'path': path,
      'secLabels':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainOsNvRamSourceReservationsSourcePtySecLabel>,
            List<Map<String, dynamic>>
          >(
            secLabels,
            (value) =>
                pulumi.Input.encodeList<
                  DomainOsNvRamSourceReservationsSourcePtySecLabel,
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
          DomainOsNvRamSourceReservationsSourcePtySecLabel.fromMap,
        ),
      ),
    );
  }
}
