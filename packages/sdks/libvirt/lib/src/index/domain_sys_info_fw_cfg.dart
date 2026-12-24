// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_sys_info_fw_cfg_entry.dart';

class const DomainSysInfoFwCfg({
  /// Sets individual entries for the firmware configuration.
  final pulumi.Input<List<DomainSysInfoFwCfgEntry>?>? entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainSysInfoFwCfgEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  DomainSysInfoFwCfgEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, DomainSysInfoFwCfgEntry.fromMap),
      ),
    );
  }
}
