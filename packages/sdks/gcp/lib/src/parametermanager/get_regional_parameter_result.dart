// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_parameter_policy_member.dart';

/// Result data returned by getRegionalParameter.
class const GetRegionalParameterResult({
  final String? createTime,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final String? format,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKey,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final String? parameterId,
  final List<GetRegionalParameterPolicyMember>? policyMembers,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final Map<String, String>? tags,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'format': ?format,
      'id': ?id,
      'kmsKey': ?kmsKey,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'parameterId': ?parameterId,
      'policyMembers': ?switch (policyMembers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalParameterPolicyMember,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'tags': ?tags,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKey: pulumi.decodeOptional(map['kmsKey'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameterId: pulumi.decodeOptional(
        map['parameterId'],
        pulumi.decodeString,
      ),
      policyMembers: pulumi.decodeOptional(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalParameterPolicyMember.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
