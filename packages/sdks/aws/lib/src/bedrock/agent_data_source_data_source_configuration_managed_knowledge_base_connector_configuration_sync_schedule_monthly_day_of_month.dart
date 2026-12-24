// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceDataSourceConfigurationManagedKnowledgeBaseConnectorConfigurationSyncScheduleMonthlyDayOfMonth({
  /// Specific day of the month, from 1 to 28.
  final pulumi.Input<int?>? dayNumber,

  /// Configure this option to run the monthly sync on the last calendar day of each month. See `lastDayOfMonth` Block for details.
  final pulumi.Input<Map<String, dynamic>?>? lastDayOfMonth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayNumber': ?dayNumber,
      'lastDayOfMonth': ?lastDayOfMonth,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayNumber: pulumi.decodeOptionalInput(map['dayNumber'], pulumi.decodeInt),
      lastDayOfMonth: pulumi.decodeOptionalInput(
        map['lastDayOfMonth'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
