// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_cleanup_policy_condition.dart';
import 'repository_cleanup_policy_most_recent_versions.dart';

class const RepositoryCleanupPolicy({
  /// Policy action.
  /// Possible values are: `DELETE`, `KEEP`.
  final pulumi.Input<String?>? action,

  /// Policy condition for matching versions.
  /// Structure is documented below.
  final pulumi.Input<RepositoryCleanupPolicyCondition?>? condition,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> id,

  /// Policy condition for retaining a minimum number of versions. May only be
  /// specified with a Keep action.
  /// Structure is documented below.
  final pulumi.Input<RepositoryCleanupPolicyMostRecentVersions?>?
  mostRecentVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'condition':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryCleanupPolicyCondition,
            Map<String, dynamic>
          >(condition, (value) => value.toMap()),
      'id': id,
      'mostRecentVersions':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryCleanupPolicyMostRecentVersions,
            Map<String, dynamic>
          >(mostRecentVersions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      condition: pulumi.decodeOptionalObjectInput(
        map['condition'],
        RepositoryCleanupPolicyCondition.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      mostRecentVersions: pulumi.decodeOptionalObjectInput(
        map['mostRecentVersions'],
        RepositoryCleanupPolicyMostRecentVersions.fromMap,
      ),
    );
  }
}
