// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getComputePolicy.
class const GetComputePolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The resource identifier.
  final String? id,

  /// The maximum degree of parallelism per job this user can use to submit jobs.
  final int? maxDegreeOfParallelismPerJob,

  /// The minimum priority per job this user can use to submit jobs.
  final int? minPriorityPerJob,

  /// The resource name.
  final String? name,

  /// The AAD object identifier for the entity to create a policy for.
  final String? objectId,

  /// The type of AAD object the object identifier refers to.
  final String? objectType,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'maxDegreeOfParallelismPerJob': ?maxDegreeOfParallelismPerJob,
      'minPriorityPerJob': ?minPriorityPerJob,
      'name': ?name,
      'objectId': ?objectId,
      'objectType': ?objectType,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxDegreeOfParallelismPerJob: pulumi.decodeOptional(
        map['maxDegreeOfParallelismPerJob'],
        pulumi.decodeInt,
      ),
      minPriorityPerJob: pulumi.decodeOptional(
        map['minPriorityPerJob'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      objectType: pulumi.decodeOptional(map['objectType'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
