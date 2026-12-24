// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_cleanup_policy_condition.dart';
import 'get_repository_cleanup_policy_most_recent_version.dart';

class const GetRepositoryCleanupPolicy({
  /// Policy action. Possible values: ["DELETE", "KEEP"]
  required final pulumi.Input<String> action,

  /// Policy condition for matching versions.
  required final pulumi.Input<List<GetRepositoryCleanupPolicyCondition>>
  conditions,
  required final pulumi.Input<String> id,

  /// Policy condition for retaining a minimum number of versions. May only be
  /// specified with a Keep action.
  required final pulumi.Input<List<GetRepositoryCleanupPolicyMostRecentVersion>>
  mostRecentVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'conditions':
          pulumi.Input.mapInputValue<
            List<GetRepositoryCleanupPolicyCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryCleanupPolicyCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': id,
      'mostRecentVersions':
          pulumi.Input.mapInputValue<
            List<GetRepositoryCleanupPolicyMostRecentVersion>,
            List<Map<String, dynamic>>
          >(
            mostRecentVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GetRepositoryCleanupPolicyMostRecentVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryCleanupPolicyCondition.fromMap,
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mostRecentVersions: pulumi.decodeInput(
        map['mostRecentVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryCleanupPolicyMostRecentVersion.fromMap,
        ),
      ),
    );
  }
}
