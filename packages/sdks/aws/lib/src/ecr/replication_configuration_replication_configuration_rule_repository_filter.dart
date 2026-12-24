// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationConfigurationReplicationConfigurationRuleRepositoryFilter({
  /// The repository filter details.
  required final pulumi.Input<String> filter,

  /// The repository filter type. The only supported value is `PREFIX_MATCH`, which is a repository name prefix specified with the filter parameter.
  required final pulumi.Input<String> filterType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'filter': filter, 'filterType': filterType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      filterType: pulumi.decodeInput(map['filterType'], pulumi.decodeString),
    );
  }
}
