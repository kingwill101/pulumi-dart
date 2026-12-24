// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Data Lake Analytics compute policy information.
class const ComputePolicyResponse({
  /// The resource identifier.
  required final pulumi.Input<String> id,

  /// The maximum degree of parallelism per job this user can use to submit jobs.
  required final pulumi.Input<int> maxDegreeOfParallelismPerJob,

  /// The minimum priority per job this user can use to submit jobs.
  required final pulumi.Input<int> minPriorityPerJob,

  /// The resource name.
  required final pulumi.Input<String> name,

  /// The AAD object identifier for the entity to create a policy for.
  required final pulumi.Input<String> objectId,

  /// The type of AAD object the object identifier refers to.
  required final pulumi.Input<String> objectType,

  /// The resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'maxDegreeOfParallelismPerJob': maxDegreeOfParallelismPerJob,
      'minPriorityPerJob': minPriorityPerJob,
      'name': name,
      'objectId': objectId,
      'objectType': objectType,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      maxDegreeOfParallelismPerJob: pulumi.decodeInput(
        map['maxDegreeOfParallelismPerJob'],
        pulumi.decodeInt,
      ),
      minPriorityPerJob: pulumi.decodeInput(
        map['minPriorityPerJob'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
