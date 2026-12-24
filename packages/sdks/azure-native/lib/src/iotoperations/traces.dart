// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'self_tracing.dart';

/// Broker Diagnostic Trace properties
class Traces {
  /// The cache size in megabytes.
  final pulumi.Input<int?>? cacheSizeMegabytes;

  /// The toggle to enable/disable traces.
  final pulumi.Input<dynamic>? mode;

  /// The self tracing properties.
  final pulumi.Input<SelfTracing?>? selfTracing;

  /// The span channel capacity.
  final pulumi.Input<int?>? spanChannelCapacity;

  /// Creates a new [Traces].
  /// [cacheSizeMegabytes] The cache size in megabytes.
  /// [mode] The toggle to enable/disable traces.
  /// [selfTracing] The self tracing properties.
  /// [spanChannelCapacity] The span channel capacity.
  new({
    pulumi.Input<int?>? cacheSizeMegabytes,
    pulumi.Input<dynamic>? mode,
    this.selfTracing,
    pulumi.Input<int?>? spanChannelCapacity,
  }) : cacheSizeMegabytes = cacheSizeMegabytes ?? pulumi.Input.fromValue(16),
       mode = mode ?? pulumi.Input.fromValue('Enabled'),
       spanChannelCapacity =
           spanChannelCapacity ?? pulumi.Input.fromValue(1000);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheSizeMegabytes': ?cacheSizeMegabytes,
      'mode': ?mode,
      'selfTracing':
          ?pulumi.Input.mapOptionalInputValue<
            SelfTracing,
            Map<String, dynamic>
          >(selfTracing, (value) => value.toMap()),
      'spanChannelCapacity': ?spanChannelCapacity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheSizeMegabytes: pulumi.decodeOptionalInput(
        map['cacheSizeMegabytes'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      selfTracing: pulumi.decodeOptionalObjectInput(
        map['selfTracing'],
        SelfTracing.fromMap,
      ),
      spanChannelCapacity: pulumi.decodeOptionalInput(
        map['spanChannelCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
