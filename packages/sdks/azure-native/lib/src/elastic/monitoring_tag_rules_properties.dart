// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_rules.dart';

/// Definition of the properties for a TagRules resource.
class const MonitoringTagRulesProperties({
  /// Rules for sending logs.
  final pulumi.Input<LogRules?>? logRules,

  /// Provisioning state of the monitoring tag rules.
  final pulumi.Input<dynamic>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logRules':
          ?pulumi.Input.mapOptionalInputValue<LogRules, Map<String, dynamic>>(
            logRules,
            (value) => value.toMap(),
          ),
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logRules: pulumi.decodeOptionalObjectInput(
        map['logRules'],
        LogRules.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
    );
  }
}
