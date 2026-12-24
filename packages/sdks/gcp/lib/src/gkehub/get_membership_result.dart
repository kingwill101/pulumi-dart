// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_membership_authority.dart';
import 'get_membership_endpoint.dart';

/// Result data returned by getMembership.
class const GetMembershipResult({
  final List<GetMembershipAuthority>? authorities,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final List<GetMembershipEndpoint>? endpoints,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? membershipId,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorities': ?switch (authorities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMembershipAuthority, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'endpoints': ?switch (endpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetMembershipEndpoint, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'membershipId': ?membershipId,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorities: pulumi.decodeOptional(
        map['authorities'],
        (value) =>
            pulumi.decodeObjectList(value, GetMembershipAuthority.fromMap),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      endpoints: pulumi.decodeOptional(
        map['endpoints'],
        (value) =>
            pulumi.decodeObjectList(value, GetMembershipEndpoint.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      membershipId: pulumi.decodeOptional(
        map['membershipId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
