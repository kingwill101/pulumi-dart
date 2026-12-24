// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceLiveTrace({
  /// Whether the log category `ConnectivityLogs` is enabled? Defaults to `true`
  final pulumi.Input<bool?>? connectivityLogsEnabled,

  /// Whether the live trace is enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Whether the log category `HttpRequestLogs` is enabled? Defaults to `true`
  final pulumi.Input<bool?>? httpRequestLogsEnabled,

  /// Whether the log category `MessagingLogs` is enabled? Defaults to `true`
  final pulumi.Input<bool?>? messagingLogsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectivityLogsEnabled': ?connectivityLogsEnabled,
      'enabled': ?enabled,
      'httpRequestLogsEnabled': ?httpRequestLogsEnabled,
      'messagingLogsEnabled': ?messagingLogsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectivityLogsEnabled: pulumi.decodeOptionalInput(
        map['connectivityLogsEnabled'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      httpRequestLogsEnabled: pulumi.decodeOptionalInput(
        map['httpRequestLogsEnabled'],
        pulumi.decodeBool,
      ),
      messagingLogsEnabled: pulumi.decodeOptionalInput(
        map['messagingLogsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
