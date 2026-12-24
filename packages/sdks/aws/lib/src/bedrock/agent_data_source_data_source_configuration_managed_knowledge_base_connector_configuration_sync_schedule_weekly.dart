// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationSyncScheduleWeekly({
  /// Day of the week on which the weekly sync runs. Valid values: `SUNDAY`, `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`.
  required final pulumi.Input<String> dayOfWeek,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dayOfWeek': dayOfWeek};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
    );
  }
}
