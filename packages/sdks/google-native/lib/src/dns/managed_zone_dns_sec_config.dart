// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_key_spec.dart';
import 'managed_zone_dns_sec_config_non_existence.dart';
import 'managed_zone_dns_sec_config_state.dart';

class const ManagedZoneDnsSecConfig({
  /// Specifies parameters for generating initial DnsKeys for this ManagedZone. Can only be changed while the state is OFF.
  final pulumi.Input<List<DnsKeySpec>?>? defaultKeySpecs,
  final pulumi.Input<String?>? kind,

  /// Specifies the mechanism for authenticated denial-of-existence responses. Can only be changed while the state is OFF.
  final pulumi.Input<ManagedZoneDnsSecConfigNonExistence?>? nonExistence,

  /// Specifies whether DNSSEC is enabled, and what mode it is in.
  final pulumi.Input<ManagedZoneDnsSecConfigState?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeySpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DnsKeySpec>,
            List<Map<String, dynamic>>
          >(
            defaultKeySpecs,
            (value) =>
                pulumi.Input.encodeList<DnsKeySpec, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'kind': ?kind,
      'nonExistence':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZoneDnsSecConfigNonExistence,
            String
          >(nonExistence, (value) => value.wireValue),
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZoneDnsSecConfigState,
            String
          >(state, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeySpecs: pulumi.decodeOptionalInput(
        map['defaultKeySpecs'],
        (value) => pulumi.decodeObjectList(value, DnsKeySpec.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      nonExistence: pulumi.decodeEnumOptionalInput(
        map['nonExistence'],
        ManagedZoneDnsSecConfigNonExistence.fromValue,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ManagedZoneDnsSecConfigState.fromValue,
      ),
    );
  }
}
