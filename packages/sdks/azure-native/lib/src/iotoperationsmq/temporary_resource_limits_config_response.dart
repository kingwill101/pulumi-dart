// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Internal knobs of Resource Limits for FE and BE
class const TemporaryResourceLimitsConfigResponse({
  /// Maximum number of messages a client can have inflight.
  required final pulumi.Input<int> maxInflightMessages,

  /// Maximum number of patch inflight per node.
  required final pulumi.Input<int> maxInflightPatches,

  /// Maximum number of patch a client can have in flight.
  required final pulumi.Input<int> maxInflightPatchesPerClient,

  /// Maximum message expiry interval, in seconds.
  final pulumi.Input<double?>? maxMessageExpirySecs,

  /// Maximum receive for external clients.
  required final pulumi.Input<double> maxQueuedMessages,

  /// Maximum receive QoS0 for external clients.
  required final pulumi.Input<double> maxQueuedQos0Messages,

  /// Maximum session expiry interval, in seconds.
  required final pulumi.Input<double> maxSessionExpirySecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInflightMessages': maxInflightMessages,
      'maxInflightPatches': maxInflightPatches,
      'maxInflightPatchesPerClient': maxInflightPatchesPerClient,
      'maxMessageExpirySecs': ?maxMessageExpirySecs,
      'maxQueuedMessages': maxQueuedMessages,
      'maxQueuedQos0Messages': maxQueuedQos0Messages,
      'maxSessionExpirySecs': maxSessionExpirySecs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInflightMessages: pulumi.decodeInput(
        map['maxInflightMessages'],
        pulumi.decodeInt,
      ),
      maxInflightPatches: pulumi.decodeInput(
        map['maxInflightPatches'],
        pulumi.decodeInt,
      ),
      maxInflightPatchesPerClient: pulumi.decodeInput(
        map['maxInflightPatchesPerClient'],
        pulumi.decodeInt,
      ),
      maxMessageExpirySecs: pulumi.decodeOptionalInput(
        map['maxMessageExpirySecs'],
        pulumi.decodeNumber,
      ),
      maxQueuedMessages: pulumi.decodeInput(
        map['maxQueuedMessages'],
        pulumi.decodeNumber,
      ),
      maxQueuedQos0Messages: pulumi.decodeInput(
        map['maxQueuedQos0Messages'],
        pulumi.decodeNumber,
      ),
      maxSessionExpirySecs: pulumi.decodeInput(
        map['maxSessionExpirySecs'],
        pulumi.decodeNumber,
      ),
    );
  }
}
