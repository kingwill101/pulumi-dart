// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_analytics.dart';

/// Container group diagnostic information.
class const ContainerGroupDiagnostics({
  /// Container group log analytics information.
  final pulumi.Input<LogAnalytics?>? logAnalytics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logAnalytics':
          ?pulumi.Input.mapOptionalInputValue<
            LogAnalytics,
            Map<String, dynamic>
          >(logAnalytics, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logAnalytics: pulumi.decodeOptionalObjectInput(
        map['logAnalytics'],
        LogAnalytics.fromMap,
      ),
    );
  }
}
