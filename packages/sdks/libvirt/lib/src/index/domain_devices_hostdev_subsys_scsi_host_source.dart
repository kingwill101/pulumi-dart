// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesHostdevSubsysScsiHostSource({
  /// Defines the protocol type for the SCSI host source.
  final pulumi.Input<String?>? protocol,

  /// Specifies the World Wide Port Name (WWPN) for the SCSI host source.
  final pulumi.Input<String?>? wwpn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'protocol': ?protocol, 'wwpn': ?wwpn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      wwpn: pulumi.decodeOptionalInput(map['wwpn'], pulumi.decodeString),
    );
  }
}
