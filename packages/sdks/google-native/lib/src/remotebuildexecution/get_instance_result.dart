// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_remotebuildexecution_admin_v1alpha_feature_policy_response.dart';

/// Result data returned by getInstance.
class const GetInstanceResult({
  /// The policy to define whether or not RBE features can be used or how they can be used.
  final GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyResponse?
  featurePolicy,

  /// The location is a GCP region. Currently only `us-central1` is supported.
  final String? location,

  /// Whether stack driver logging is enabled for the instance.
  final bool? loggingEnabled,

  /// Instance resource name formatted as: `projects/[PROJECT_ID]/instances/[INSTANCE_ID]`. Name should not be populated when creating an instance since it is provided in the `instance_id` field.
  final String? name,

  /// State of the instance.
  final String? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featurePolicy': ?featurePolicy?.toMap(),
      'location': ?location,
      'loggingEnabled': ?loggingEnabled,
      'name': ?name,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featurePolicy: pulumi.decodeNullableObject(
        map['featurePolicy'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaFeaturePolicyResponse
            .fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loggingEnabled: pulumi.decodeOptional(
        map['loggingEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
    );
  }
}
