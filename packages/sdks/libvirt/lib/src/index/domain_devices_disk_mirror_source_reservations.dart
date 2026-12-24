// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_source_reservations_source.dart';

class const DomainDevicesDiskMirrorSourceReservations({
  /// Controls whether reservations are enabled for the network storage source.
  final pulumi.Input<String?>? enabled,

  /// Specifies if the reservations are managed by a higher-level resource management layer.
  final pulumi.Input<bool?>? managed,
  final pulumi.Input<String?>? migration,

  /// Configures the source from which reservations are allocated for network storage.
  final pulumi.Input<DomainDevicesDiskMirrorSourceReservationsSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'managed': ?managed,
      'migration': ?migration,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceReservationsSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      managed: pulumi.decodeOptionalInput(map['managed'], pulumi.decodeBool),
      migration: pulumi.decodeOptionalInput(
        map['migration'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        DomainDevicesDiskMirrorSourceReservationsSource.fromMap,
      ),
    );
  }
}
