// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_sys_info_fw_cfg.dart';
import 'domain_sys_info_smbios.dart';

class const DomainSysInfo({
  /// Configures the firmware configuration settings for the virtual machine.
  final pulumi.Input<DomainSysInfoFwCfg?>? fwCfg,

  /// Configures the SMBIOS system information for the virtual machine.
  final pulumi.Input<DomainSysInfoSmbios?>? smbios,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fwCfg':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSysInfoFwCfg,
            Map<String, dynamic>
          >(fwCfg, (value) => value.toMap()),
      'smbios':
          ?pulumi.Input.mapOptionalInputValue<
            DomainSysInfoSmbios,
            Map<String, dynamic>
          >(smbios, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fwCfg: pulumi.decodeOptionalObjectInput(
        map['fwCfg'],
        DomainSysInfoFwCfg.fromMap,
      ),
      smbios: pulumi.decodeOptionalObjectInput(
        map['smbios'],
        DomainSysInfoSmbios.fromMap,
      ),
    );
  }
}
