// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_postgresql_flexible_server_default_retention_rule_life_cycle.dart';

class const BackupPolicyPostgresqlFlexibleServerDefaultRetentionRule({
  /// A `lifeCycle` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    List<BackupPolicyPostgresqlFlexibleServerDefaultRetentionRuleLifeCycle>
  >
  lifeCycles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lifeCycles':
          pulumi.Input.mapInputValue<
            List<
              BackupPolicyPostgresqlFlexibleServerDefaultRetentionRuleLifeCycle
            >,
            List<Map<String, dynamic>>
          >(
            lifeCycles,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyPostgresqlFlexibleServerDefaultRetentionRuleLifeCycle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lifeCycles: pulumi.decodeInput(
        map['lifeCycles'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyPostgresqlFlexibleServerDefaultRetentionRuleLifeCycle
              .fromMap,
        ),
      ),
    );
  }
}
