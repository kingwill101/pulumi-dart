// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_configuration_replication_configuration_rule.dart';

class const ReplicationConfigurationReplicationConfiguration({
  /// The replication rules for a replication configuration. A maximum of 10 are allowed per `replicationConfiguration`. See Rule
  required final pulumi.Input<
    List<ReplicationConfigurationReplicationConfigurationRule>
  >
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'rules':
          pulumi.Input.mapInputValue<
            List<ReplicationConfigurationReplicationConfigurationRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ReplicationConfigurationReplicationConfigurationRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          ReplicationConfigurationReplicationConfigurationRule.fromMap,
        ),
      ),
    );
  }
}
