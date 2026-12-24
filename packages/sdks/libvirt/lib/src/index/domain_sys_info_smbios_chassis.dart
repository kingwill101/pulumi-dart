// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_sys_info_smbios_chassis_entry.dart';

class const DomainSysInfoSmbiosChassis({
  /// Defines individual entries for the chassis information in the SMBIOS configuration.
  final pulumi.Input<List<DomainSysInfoSmbiosChassisEntry>?>? entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainSysInfoSmbiosChassisEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  DomainSysInfoSmbiosChassisEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainSysInfoSmbiosChassisEntry.fromMap,
        ),
      ),
    );
  }
}
