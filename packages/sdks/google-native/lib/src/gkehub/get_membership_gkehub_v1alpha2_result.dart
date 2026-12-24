// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_response_gkehub_v1alpha2.dart';
import 'membership_endpoint_response_gkehub_v1alpha2.dart';
import 'membership_state_response_gkehub_v1alpha2.dart';
import 'monitoring_config_response_gkehub_v1alpha2.dart';

/// Result data returned by getMembership.
class const GetMembershipGkehubV1alpha2Result({
  /// Optional. How to identify workloads from this Membership. See the documentation on Workload Identity for more details: https://cloud.google.com/kubernetes-engine/docs/how-to/workload-identity
  final AuthorityResponseGkehubV1alpha2? authority,

  /// When the Membership was created.
  final String? createTime,

  /// When the Membership was deleted.
  final String? deleteTime,

  /// Description of this membership, limited to 63 characters. Must match the regex: `a-zA-Z0-9*` This field is present for legacy purposes.
  final String? description,

  /// Optional. Endpoint information to reach this member.
  final MembershipEndpointResponseGkehubV1alpha2? endpoint,

  /// Optional. An externally-generated and managed ID for this Membership. This ID may be modified after creation, but this is not recommended. For GKE clusters, external_id is managed by the Hub API and updates will be ignored. The ID must match the regex: `a-zA-Z0-9*` If this Membership represents a Kubernetes cluster, this value should be set to the UID of the `kube-system` namespace object.
  final String? externalId,

  /// Optional. The infrastructure type this Membership is running on.
  final String? infrastructureType,

  /// Optional. Labels for this membership.
  final Map<String, String>? labels,

  /// For clusters using Connect, the timestamp of the most recent connection established with Google Cloud. This time is updated every several minutes, not continuously. For clusters that do not use GKE Connect, or that have never connected successfully, this field will be unset.
  final String? lastConnectionTime,

  /// Optional. The monitoring config information for this membership.
  final MonitoringConfigResponseGkehubV1alpha2? monitoringConfig,

  /// The full, unique name of this Membership resource in the format `projects/*/locations/*/memberships/{membership_id}`, set during creation. `membership_id` must be a valid RFC 1123 compliant DNS label: 1. At most 63 characters in length 2. It must consist of lower case alphanumeric characters or `-` 3. It must start and end with an alphanumeric character Which can be expressed as the regex: `[a-z0-9]([-a-z0-9]*[a-z0-9])?`, with a maximum length of 63 characters.
  final String? name,

  /// State of the Membership resource.
  final MembershipStateResponseGkehubV1alpha2? state,

  /// Google-generated UUID for this resource. This is unique across all Membership resources. If a Membership resource is deleted and another resource with the same name is created, it gets a different unique_id.
  final String? uniqueId,

  /// When the Membership was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority': ?authority?.toMap(),
      'createTime': ?createTime,
      'deleteTime': ?deleteTime,
      'description': ?description,
      'endpoint': ?endpoint?.toMap(),
      'externalId': ?externalId,
      'infrastructureType': ?infrastructureType,
      'labels': ?labels,
      'lastConnectionTime': ?lastConnectionTime,
      'monitoringConfig': ?monitoringConfig?.toMap(),
      'name': ?name,
      'state': ?state?.toMap(),
      'uniqueId': ?uniqueId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeNullableObject(
        map['authority'],
        AuthorityResponseGkehubV1alpha2.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeNullableObject(
        map['endpoint'],
        MembershipEndpointResponseGkehubV1alpha2.fromMap,
      ),
      externalId: pulumi.decodeOptional(map['externalId'], pulumi.decodeString),
      infrastructureType: pulumi.decodeOptional(
        map['infrastructureType'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastConnectionTime: pulumi.decodeOptional(
        map['lastConnectionTime'],
        pulumi.decodeString,
      ),
      monitoringConfig: pulumi.decodeNullableObject(
        map['monitoringConfig'],
        MonitoringConfigResponseGkehubV1alpha2.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeNullableObject(
        map['state'],
        MembershipStateResponseGkehubV1alpha2.fromMap,
      ),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
