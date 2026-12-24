// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getZone.
class const GetZoneResult({
  /// ARN of the Hosted Zone.
  final String? arn,

  /// Caller Reference of the Hosted Zone.
  final String? callerReference,

  /// Comment field of the Hosted Zone.
  final String? comment,

  /// Boolean to indicate whether to enable accelerated recovery for the hosted zone.
  final bool? enableAcceleratedRecovery,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The description provided by the service that created the Hosted Zone (e.g., `arn:aws:servicediscovery:us-east-1:1234567890:namespace/ns-xxxxxxxxxxxxxxxx`).
  final String? linkedServiceDescription,

  /// The service that created the Hosted Zone (e.g., `servicediscovery.amazonaws.com`).
  final String? linkedServicePrincipal,

  /// The Hosted Zone name.
  final String? name,

  /// List of DNS name servers for the Hosted Zone.
  final List<String>? nameServers,

  /// The Route 53 name server that created the SOA record.
  final String? primaryNameServer,

  /// Indicates whether this is a private hosted zone.
  final bool? privateZone,

  /// The number of Record Set in the Hosted Zone.
  final int? resourceRecordSetCount,

  /// A map of tags assigned to the Hosted Zone.
  final Map<String, String>? tags,
  final String? vpcId,

  /// The Hosted Zone identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'callerReference': ?callerReference,
      'comment': ?comment,
      'enableAcceleratedRecovery': ?enableAcceleratedRecovery,
      'id': ?id,
      'linkedServiceDescription': ?linkedServiceDescription,
      'linkedServicePrincipal': ?linkedServicePrincipal,
      'name': ?name,
      'nameServers': ?nameServers,
      'primaryNameServer': ?primaryNameServer,
      'privateZone': ?privateZone,
      'resourceRecordSetCount': ?resourceRecordSetCount,
      'tags': ?tags,
      'vpcId': ?vpcId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      callerReference: pulumi.decodeOptional(
        map['callerReference'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      enableAcceleratedRecovery: pulumi.decodeOptional(
        map['enableAcceleratedRecovery'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      linkedServiceDescription: pulumi.decodeOptional(
        map['linkedServiceDescription'],
        pulumi.decodeString,
      ),
      linkedServicePrincipal: pulumi.decodeOptional(
        map['linkedServicePrincipal'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameServers: pulumi.decodeOptional(
        map['nameServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      primaryNameServer: pulumi.decodeOptional(
        map['primaryNameServer'],
        pulumi.decodeString,
      ),
      privateZone: pulumi.decodeOptional(map['privateZone'], pulumi.decodeBool),
      resourceRecordSetCount: pulumi.decodeOptional(
        map['resourceRecordSetCount'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
