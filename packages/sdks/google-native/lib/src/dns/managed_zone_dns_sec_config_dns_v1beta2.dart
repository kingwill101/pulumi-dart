// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_key_spec_dns_v1beta2.dart';
import 'managed_zone_dns_sec_config_non_existence_dns_v1beta2.dart';
import 'managed_zone_dns_sec_config_state_dns_v1beta2.dart';

class const ManagedZoneDnsSecConfigDnsV1beta2({
  /// Specifies parameters for generating initial DnsKeys for this ManagedZone. Can only be changed while the state is OFF.
  final pulumi.Input<List<DnsKeySpecDnsV1beta2>?>? defaultKeySpecs,
  final pulumi.Input<String?>? kind,

  /// Specifies the mechanism for authenticated denial-of-existence responses. Can only be changed while the state is OFF.
  final pulumi.Input<ManagedZoneDnsSecConfigNonExistenceDnsV1beta2?>?
  nonExistence,

  /// Specifies whether DNSSEC is enabled, and what mode it is in.
  final pulumi.Input<ManagedZoneDnsSecConfigStateDnsV1beta2?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeySpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DnsKeySpecDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            defaultKeySpecs,
            (value) =>
                pulumi.Input.encodeList<
                  DnsKeySpecDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'nonExistence':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZoneDnsSecConfigNonExistenceDnsV1beta2,
            String
          >(nonExistence, (value) => value.wireValue),
      'state':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedZoneDnsSecConfigStateDnsV1beta2,
            String
          >(state, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeySpecs: pulumi.decodeOptionalInput(
        map['defaultKeySpecs'],
        (value) => pulumi.decodeObjectList(value, DnsKeySpecDnsV1beta2.fromMap),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      nonExistence: pulumi.decodeEnumOptionalInput(
        map['nonExistence'],
        ManagedZoneDnsSecConfigNonExistenceDnsV1beta2.fromValue,
      ),
      state: pulumi.decodeEnumOptionalInput(
        map['state'],
        ManagedZoneDnsSecConfigStateDnsV1beta2.fromValue,
      ),
    );
  }
}
