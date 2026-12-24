// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_sys_info_smbios_processor_entry.dart';

class const DomainSysInfoSmbiosProcessor({
  /// Specifies individual entries for processor information in the SMBIOS.
  final pulumi.Input<List<DomainSysInfoSmbiosProcessorEntry>?>? entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainSysInfoSmbiosProcessorEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  DomainSysInfoSmbiosProcessorEntry,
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
          DomainSysInfoSmbiosProcessorEntry.fromMap,
        ),
      ),
    );
  }
}
