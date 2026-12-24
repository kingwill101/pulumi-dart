// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_membership_binding_state.dart';

/// Result data returned by getMembershipBinding.
class const GetMembershipBindingResult({
  final String? createTime,
  final String? deleteTime,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? membershipBindingId,
  final String? membershipId,
  final String? name,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? scope,
  final List<GetMembershipBindingState>? states,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'membershipBindingId': ?membershipBindingId,
      'membershipId': ?membershipId,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'scope': ?scope,
      'states': ?switch (states) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetMembershipBindingState,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      membershipBindingId: pulumi.decodeOptional(
        map['membershipBindingId'],
        pulumi.decodeString,
      ),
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
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      states: pulumi.decodeOptional(
        map['states'],
        (value) =>
            pulumi.decodeObjectList(value, GetMembershipBindingState.fromMap),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
