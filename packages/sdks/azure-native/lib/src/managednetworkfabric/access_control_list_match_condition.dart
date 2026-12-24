// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_control_list_port_condition.dart';
import 'ip_match_condition.dart';
import 'vlan_match_condition.dart';

/// Defines the match condition that is supported to filter the traffic.
class const AccessControlListMatchCondition({
  /// List of DSCP Markings that need to be matched.
  final pulumi.Input<List<String>?>? dscpMarkings,

  /// List of ether type values that need to be matched.
  final pulumi.Input<List<String>?>? etherTypes,

  /// List of IP fragment packets that need to be matched.
  final pulumi.Input<List<String>?>? fragments,

  /// IP condition that needs to be matched.
  final pulumi.Input<IpMatchCondition?>? ipCondition,

  /// List of IP Lengths that need to be matched.
  final pulumi.Input<List<String>?>? ipLengths,

  /// Defines the port condition that needs to be matched.
  final pulumi.Input<AccessControlListPortCondition?>? portCondition,

  /// List of the protocols that need to be matched.
  final pulumi.Input<List<String>?>? protocolTypes,

  /// List of TTL [Time To Live] values that need to be matched.
  final pulumi.Input<List<String>?>? ttlValues,

  /// Vlan match condition that needs to be matched.
  final pulumi.Input<VlanMatchCondition?>? vlanMatchCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dscpMarkings': ?dscpMarkings,
      'etherTypes': ?etherTypes,
      'fragments': ?fragments,
      'ipCondition':
          ?pulumi.Input.mapOptionalInputValue<
            IpMatchCondition,
            Map<String, dynamic>
          >(ipCondition, (value) => value.toMap()),
      'ipLengths': ?ipLengths,
      'portCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AccessControlListPortCondition,
            Map<String, dynamic>
          >(portCondition, (value) => value.toMap()),
      'protocolTypes': ?protocolTypes,
      'ttlValues': ?ttlValues,
      'vlanMatchCondition':
          ?pulumi.Input.mapOptionalInputValue<
            VlanMatchCondition,
            Map<String, dynamic>
          >(vlanMatchCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dscpMarkings: pulumi.decodeOptionalInput(
        map['dscpMarkings'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etherTypes: pulumi.decodeOptionalInput(
        map['etherTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fragments: pulumi.decodeOptionalInput(
        map['fragments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipCondition: pulumi.decodeOptionalObjectInput(
        map['ipCondition'],
        IpMatchCondition.fromMap,
      ),
      ipLengths: pulumi.decodeOptionalInput(
        map['ipLengths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      portCondition: pulumi.decodeOptionalObjectInput(
        map['portCondition'],
        AccessControlListPortCondition.fromMap,
      ),
      protocolTypes: pulumi.decodeOptionalInput(
        map['protocolTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ttlValues: pulumi.decodeOptionalInput(
        map['ttlValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vlanMatchCondition: pulumi.decodeOptionalObjectInput(
        map['vlanMatchCondition'],
        VlanMatchCondition.fromMap,
      ),
    );
  }
}
