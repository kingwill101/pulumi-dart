// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNetwork.
class const GetNetworkResult({
  /// (bool) Whether delete protection is enabled.
  final bool? deleteProtection,

  /// (bool) Indicates if the routes from this network should be exposed to the vSwitch connection. The exposing only takes effect if a vSwitch connection is active.
  final bool? exposeRoutesToVswitch,

  /// Unique ID of the Network.
  final int? id,

  /// IPv4 prefix of the Network.
  final String? ipRange,
  final Map<String, String>? labels,
  final bool? mostRecent,

  /// Name of the Network.
  final String? name,
  final String? withSelector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteProtection': ?deleteProtection,
      'exposeRoutesToVswitch': ?exposeRoutesToVswitch,
      'id': ?id,
      'ipRange': ?ipRange,
      'labels': ?labels,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'withSelector': ?withSelector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteProtection: pulumi.decodeOptional(
        map['deleteProtection'],
        pulumi.decodeBool,
      ),
      exposeRoutesToVswitch: pulumi.decodeOptional(
        map['exposeRoutesToVswitch'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      ipRange: pulumi.decodeOptional(map['ipRange'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
    );
  }
}
