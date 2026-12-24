// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_diagnostics_log_analytics.dart';

class const GroupDiagnostics({
  /// A `logAnalytics` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<GroupDiagnosticsLogAnalytics> logAnalytics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalytics':
          pulumi.Input.mapInputValue<
            GroupDiagnosticsLogAnalytics,
            Map<String, dynamic>
          >(logAnalytics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalytics: pulumi.decodeObjectInput(
        map['logAnalytics'],
        GroupDiagnosticsLogAnalytics.fromMap,
      ),
    );
  }
}
