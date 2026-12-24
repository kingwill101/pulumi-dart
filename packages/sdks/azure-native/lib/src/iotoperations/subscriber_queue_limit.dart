// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings of Subscriber Queue Limit.
class SubscriberQueueLimit {
  /// The maximum length of the queue before messages start getting dropped.
  final pulumi.Input<double?>? length;

  /// The strategy to use for dropping messages from the queue.
  final pulumi.Input<dynamic>? strategy;

  /// Creates a new [SubscriberQueueLimit].
  /// [length] The maximum length of the queue before messages start getting dropped.
  /// [strategy] The strategy to use for dropping messages from the queue.
  new({this.length, pulumi.Input<dynamic>? strategy})
    : strategy = strategy ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'length': ?length, 'strategy': ?strategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      length: pulumi.decodeOptionalInput(map['length'], pulumi.decodeNumber),
      strategy: pulumi.decodeOptionalInput(map['strategy'], (value) => value),
    );
  }
}
