// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_secret_customer_managed_encryption.dart';
import 'get_regional_secret_policy_member.dart';
import 'get_regional_secret_rotation.dart';
import 'get_regional_secret_topic.dart';

/// Result data returned by getRegionalSecret.
class const GetRegionalSecretResult({
  final Map<String, String>? annotations,
  final String? createTime,
  final List<GetRegionalSecretCustomerManagedEncryption>?
  customerManagedEncryptions,
  final String? deletionPolicy,
  final bool? deletionProtection,
  final Map<String, String>? effectiveAnnotations,
  final Map<String, String>? effectiveLabels,
  final String? expireTime,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final Map<String, String>? labels,
  final String? location,
  final String? name,
  final List<GetRegionalSecretPolicyMember>? policyMembers,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final List<GetRegionalSecretRotation>? rotations,
  final String? secretId,
  final String? secretType,
  final Map<String, String>? tags,
  final List<GetRegionalSecretTopic>? topics,
  final String? ttl,
  final Map<String, String>? versionAliases,
  final String? versionDestroyTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'customerManagedEncryptions': ?switch (customerManagedEncryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalSecretCustomerManagedEncryption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'expireTime': ?expireTime,
      'id': ?id,
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'policyMembers': ?switch (policyMembers) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalSecretPolicyMember,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'rotations': ?switch (rotations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalSecretRotation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'secretId': ?secretId,
      'secretType': ?secretType,
      'tags': ?tags,
      'topics': ?switch (topics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetRegionalSecretTopic, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ttl': ?ttl,
      'versionAliases': ?versionAliases,
      'versionDestroyTtl': ?versionDestroyTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      customerManagedEncryptions: pulumi.decodeOptional(
        map['customerManagedEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretCustomerManagedEncryption.fromMap,
        ),
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      effectiveAnnotations: pulumi.decodeOptional(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policyMembers: pulumi.decodeOptional(
        map['policyMembers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionalSecretPolicyMember.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      rotations: pulumi.decodeOptional(
        map['rotations'],
        (value) =>
            pulumi.decodeObjectList(value, GetRegionalSecretRotation.fromMap),
      ),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
      secretType: pulumi.decodeOptional(map['secretType'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      topics: pulumi.decodeOptional(
        map['topics'],
        (value) =>
            pulumi.decodeObjectList(value, GetRegionalSecretTopic.fromMap),
      ),
      ttl: pulumi.decodeOptional(map['ttl'], pulumi.decodeString),
      versionAliases: pulumi.decodeOptional(
        map['versionAliases'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionDestroyTtl: pulumi.decodeOptional(
        map['versionDestroyTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
