// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dapr PubSub Bulk Subscription Options.
class DaprSubscriptionBulkSubscribeOptionsResponse {
  /// Enable bulk subscription
  final pulumi.Input<bool?>? enabled;

  /// Maximum duration in milliseconds to wait before a bulk message is sent to the app.
  final pulumi.Input<int?>? maxAwaitDurationMs;

  /// Maximum number of messages to deliver in a bulk message.
  final pulumi.Input<int?>? maxMessagesCount;

  /// Creates a new [DaprSubscriptionBulkSubscribeOptionsResponse].
  /// [enabled] Enable bulk subscription
  /// [maxAwaitDurationMs] Maximum duration in milliseconds to wait before a bulk message is sent to the app.
  /// [maxMessagesCount] Maximum number of messages to deliver in a bulk message.
  new({
    pulumi.Input<bool?>? enabled,
    this.maxAwaitDurationMs,
    this.maxMessagesCount,
  }) : enabled = enabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxAwaitDurationMs': ?maxAwaitDurationMs,
      'maxMessagesCount': ?maxMessagesCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxAwaitDurationMs: pulumi.decodeOptionalInput(
        map['maxAwaitDurationMs'],
        pulumi.decodeInt,
      ),
      maxMessagesCount: pulumi.decodeOptionalInput(
        map['maxMessagesCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
