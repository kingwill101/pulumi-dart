// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getManagedZone.
class const GetManagedZoneResult({
  /// A textual description field.
  final String? description,

  /// The fully qualified DNS name of this zone, e.g. `example.io.`.
  final String? dnsName,
  final String? id,
  final String? managedZoneId,
  final String? name,

  /// The list of nameservers that will be authoritative for this
  /// domain. Use NS records to redirect from your DNS provider to these names,
  /// thus making Google Cloud DNS authoritative for this zone.
  final List<String>? nameServers,
  final String? project,

  /// The zone's visibility: public zones are exposed to the Internet,
  /// while private zones are visible only to Virtual Private Cloud resources.
  final String? visibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'dnsName': ?dnsName,
      'id': ?id,
      'managedZoneId': ?managedZoneId,
      'name': ?name,
      'nameServers': ?nameServers,
      'project': ?project,
      'visibility': ?visibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsName: pulumi.decodeOptional(map['dnsName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedZoneId: pulumi.decodeOptional(
        map['managedZoneId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      visibility: pulumi.decodeOptional(map['visibility'], pulumi.decodeString),
    );
  }
}
