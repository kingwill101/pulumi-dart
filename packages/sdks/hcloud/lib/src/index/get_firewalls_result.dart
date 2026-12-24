// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewalls_firewall.dart';

/// Result data returned by getFirewalls.
class const GetFirewallsResult({
  /// (list) List of all matching firewalls. See `data.hcloud_firewall` for schema.
  final List<GetFirewallsFirewall>? firewalls,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? mostRecent,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firewalls': ?switch (firewalls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallsFirewall, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'mostRecent': ?mostRecent,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firewalls: pulumi.decodeOptional(
        map['firewalls'],
        (value) => pulumi.decodeObjectList(value, GetFirewallsFirewall.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
