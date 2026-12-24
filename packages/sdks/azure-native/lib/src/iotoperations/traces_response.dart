// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'self_tracing_response.dart';

/// Broker Diagnostic Trace properties
class TracesResponse {
  /// The cache size in megabytes.
  final pulumi.Input<int?>? cacheSizeMegabytes;

  /// The toggle to enable/disable traces.
  final pulumi.Input<String?>? mode;

  /// The self tracing properties.
  final pulumi.Input<SelfTracingResponse?>? selfTracing;

  /// The span channel capacity.
  final pulumi.Input<int?>? spanChannelCapacity;

  /// Creates a new [TracesResponse].
  /// [cacheSizeMegabytes] The cache size in megabytes.
  /// [mode] The toggle to enable/disable traces.
  /// [selfTracing] The self tracing properties.
  /// [spanChannelCapacity] The span channel capacity.
  new({
    pulumi.Input<int?>? cacheSizeMegabytes,
    pulumi.Input<String?>? mode,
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
            SelfTracingResponse,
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
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      selfTracing: pulumi.decodeOptionalObjectInput(
        map['selfTracing'],
        SelfTracingResponse.fromMap,
      ),
      spanChannelCapacity: pulumi.decodeOptionalInput(
        map['spanChannelCapacity'],
        pulumi.decodeInt,
      ),
    );
  }
}
