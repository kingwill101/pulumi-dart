// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authority_gkehub_v1alpha2.dart';
import 'membership_endpoint_gkehub_v1alpha2.dart';
import 'membership_infrastructure_type.dart';
import 'monitoring_config_gkehub_v1alpha2.dart';

/// {@template pulumi_gkehub_v1alpha2_membership_gkehub_v1alpha2_args_doc}
/// The set of arguments for Membership.
/// {@endtemplate}
/// {@macro pulumi_gkehub_v1alpha2_membership_gkehub_v1alpha2_args_doc}
class const MembershipGkehubV1alpha2Args({
  /// Optional. How to identify workloads from this Membership. See the documentation on Workload Identity for more details: https://cloud.google.com/kubernetes-engine/docs/how-to/workload-identity
  final pulumi.Input<AuthorityGkehubV1alpha2?>? authority,

  /// Optional. Endpoint information to reach this member.
  final pulumi.Input<MembershipEndpointGkehubV1alpha2?>? endpoint,

  /// Optional. An externally-generated and managed ID for this Membership. This ID may be modified after creation, but this is not recommended. For GKE clusters, external_id is managed by the Hub API and updates will be ignored. The ID must match the regex: `a-zA-Z0-9*` If this Membership represents a Kubernetes cluster, this value should be set to the UID of the `kube-system` namespace object.
  final pulumi.Input<String?>? externalId,

  /// Optional. The infrastructure type this Membership is running on.
  final pulumi.Input<MembershipInfrastructureType?>? infrastructureType,

  /// Optional. Labels for this membership.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Required. Client chosen ID for the membership. `membership_id` must be a valid RFC 1123 compliant DNS label: 1. At most 63 characters in length 2. It must consist of lower case alphanumeric characters or `-` 3. It must start and end with an alphanumeric character Which can be expressed as the regex: `[a-z0-9]([-a-z0-9]*[a-z0-9])?`, with a maximum length of 63 characters.
  required final pulumi.Input<String> membershipId,

  /// Optional. The monitoring config information for this membership.
  final pulumi.Input<MonitoringConfigGkehubV1alpha2?>? monitoringConfig,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorityGkehubV1alpha2,
            Map<String, dynamic>
          >(authority, (value) => value.toMap()),
      'endpoint':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipEndpointGkehubV1alpha2,
            Map<String, dynamic>
          >(endpoint, (value) => value.toMap()),
      'externalId': ?externalId,
      'infrastructureType':
          ?pulumi.Input.mapOptionalInputValue<
            MembershipInfrastructureType,
            String
          >(infrastructureType, (value) => value.wireValue),
      'labels': ?labels,
      'location': ?location,
      'membershipId': membershipId,
      'monitoringConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MonitoringConfigGkehubV1alpha2,
            Map<String, dynamic>
          >(monitoringConfig, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeOptionalObjectInput(
        map['authority'],
        AuthorityGkehubV1alpha2.fromMap,
      ),
      endpoint: pulumi.decodeOptionalObjectInput(
        map['endpoint'],
        MembershipEndpointGkehubV1alpha2.fromMap,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      infrastructureType: pulumi.decodeEnumOptionalInput(
        map['infrastructureType'],
        MembershipInfrastructureType.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      membershipId: pulumi.decodeInput(
        map['membershipId'],
        pulumi.decodeString,
      ),
      monitoringConfig: pulumi.decodeOptionalObjectInput(
        map['monitoringConfig'],
        MonitoringConfigGkehubV1alpha2.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
