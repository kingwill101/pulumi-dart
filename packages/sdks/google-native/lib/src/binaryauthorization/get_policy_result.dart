// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gke_policy_response.dart';

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// Optional. A description comment about the policy.
  final String? description,

  /// Optional. GKE platform-specific policy.
  final GkePolicyResponse? gkePolicy,

  /// The relative resource name of the Binary Authorization platform policy, in the form of `projects/*/platforms/*/policies/*`.
  final String? name,

  /// Time when the policy was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'gkePolicy': ?gkePolicy?.toMap(),
      'name': ?name,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      gkePolicy: pulumi.decodeNullableObject(
        map['gkePolicy'],
        GkePolicyResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
