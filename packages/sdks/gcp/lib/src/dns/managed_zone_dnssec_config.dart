// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_zone_dnssec_config_default_key_spec.dart';

class const ManagedZoneDnssecConfig({
  /// Specifies parameters that will be used for generating initial DnsKeys
  /// for this ManagedZone. If you provide a spec for keySigning or zoneSigning,
  /// you must also provide one for the other.
  /// defaultKeySpecs can only be updated when the state is `off`.
  /// Structure is documented below.
  final pulumi.Input<List<ManagedZoneDnssecConfigDefaultKeySpec>?>?
  defaultKeySpecs,

  /// Identifies what kind of resource this is
  final pulumi.Input<String?>? kind,

  /// Specifies the mechanism used to provide authenticated denial-of-existence responses.
  /// nonExistence can only be updated when the state is `off`.
  /// Possible values are: `nsec`, `nsec3`.
  final pulumi.Input<String?>? nonExistence,

  /// Specifies whether DNSSEC is enabled, and what mode it is in
  /// Possible values are: `off`, `on`, `transfer`.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultKeySpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedZoneDnssecConfigDefaultKeySpec>,
            List<Map<String, dynamic>>
          >(
            defaultKeySpecs,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedZoneDnssecConfigDefaultKeySpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': ?kind,
      'nonExistence': ?nonExistence,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultKeySpecs: pulumi.decodeOptionalInput(
        map['defaultKeySpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedZoneDnssecConfigDefaultKeySpec.fromMap,
        ),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      nonExistence: pulumi.decodeOptionalInput(
        map['nonExistence'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
