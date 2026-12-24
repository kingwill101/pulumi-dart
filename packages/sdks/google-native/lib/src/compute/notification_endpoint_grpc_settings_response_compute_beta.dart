// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_beta.dart';

/// Represents a gRPC setting that describes one gRPC notification endpoint and the retry duration attempting to send notification to this endpoint.
class const NotificationEndpointGrpcSettingsResponseComputeBeta({
  /// Optional. If specified, this field is used to set the authority header by the sender of notifications. See https://tools.ietf.org/html/rfc7540#section-8.1.2.3
  required final pulumi.Input<String> authority,

  /// Endpoint to which gRPC notifications are sent. This must be a valid gRPCLB DNS name.
  required final pulumi.Input<String> endpoint,

  /// Optional. If specified, this field is used to populate the "name" field in gRPC requests.
  required final pulumi.Input<String> payloadName,

  /// Optional. This field is used to configure how often to send a full update of all non-healthy backends. If unspecified, full updates are not sent. If specified, must be in the range between 600 seconds to 3600 seconds. Nanos are disallowed. Can only be set for regional notification endpoints.
  required final pulumi.Input<DurationResponseComputeBeta> resendInterval,

  /// How much time (in seconds) is spent attempting notification retries until a successful response is received. Default is 30s. Limit is 20m (1200s). Must be a positive number.
  required final pulumi.Input<int> retryDurationSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authority': authority,
      'endpoint': endpoint,
      'payloadName': payloadName,
      'resendInterval':
          pulumi.Input.mapInputValue<
            DurationResponseComputeBeta,
            Map<String, dynamic>
          >(resendInterval, (value) => value.toMap()),
      'retryDurationSec': retryDurationSec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authority: pulumi.decodeInput(map['authority'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      payloadName: pulumi.decodeInput(map['payloadName'], pulumi.decodeString),
      resendInterval: pulumi.decodeObjectInput(
        map['resendInterval'],
        DurationResponseComputeBeta.fromMap,
      ),
      retryDurationSec: pulumi.decodeInput(
        map['retryDurationSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
