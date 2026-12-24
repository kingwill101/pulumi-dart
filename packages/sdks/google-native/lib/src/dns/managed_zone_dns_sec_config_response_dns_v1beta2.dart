// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_key_spec_response_dns_v1beta2.dart';

class const ManagedZoneDnsSecConfigResponseDnsV1beta2({
  /// Specifies parameters for generating initial DnsKeys for this ManagedZone. Can only be changed while the state is OFF.
  required final pulumi.Input<List<DnsKeySpecResponseDnsV1beta2>>
  defaultKeySpecs,
  required final pulumi.Input<String> kind,

  /// Specifies the mechanism for authenticated denial-of-existence responses. Can only be changed while the state is OFF.
  required final pulumi.Input<String> nonExistence,

  /// Specifies whether DNSSEC is enabled, and what mode it is in.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeySpecs':
          pulumi.Input.mapInputValue<
            List<DnsKeySpecResponseDnsV1beta2>,
            List<Map<String, dynamic>>
          >(
            defaultKeySpecs,
            (value) =>
                pulumi.Input.encodeList<
                  DnsKeySpecResponseDnsV1beta2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'nonExistence': nonExistence,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeySpecs: pulumi.decodeInput(
        map['defaultKeySpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          DnsKeySpecResponseDnsV1beta2.fromMap,
        ),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      nonExistence: pulumi.decodeInput(
        map['nonExistence'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
