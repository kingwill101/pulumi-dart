// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The parameters used to create a new compute policy while creating a new Data Lake Analytics account.
class const CreateComputePolicyWithAccountParameters({
  /// The maximum degree of parallelism per job this user can use to submit jobs. This property, the min priority per job property, or both must be passed.
  final pulumi.Input<int?>? maxDegreeOfParallelismPerJob,

  /// The minimum priority per job this user can use to submit jobs. This property, the max degree of parallelism per job property, or both must be passed.
  final pulumi.Input<int?>? minPriorityPerJob,

  /// The unique name of the compute policy to create.
  required final pulumi.Input<String> name,

  /// The AAD object identifier for the entity to create a policy for.
  required final pulumi.Input<String> objectId,

  /// The type of AAD object the object identifier refers to.
  required final pulumi.Input<dynamic> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxDegreeOfParallelismPerJob': ?maxDegreeOfParallelismPerJob,
      'minPriorityPerJob': ?minPriorityPerJob,
      'name': name,
      'objectId': objectId,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxDegreeOfParallelismPerJob: pulumi.decodeOptionalInput(
        map['maxDegreeOfParallelismPerJob'],
        pulumi.decodeInt,
      ),
      minPriorityPerJob: pulumi.decodeOptionalInput(
        map['minPriorityPerJob'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], (value) => value),
    );
  }
}
