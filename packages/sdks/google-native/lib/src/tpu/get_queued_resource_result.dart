// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guaranteed_response.dart';
import 'queued_resource_state_response.dart';
import 'queueing_policy_response.dart';
import 'tpu_response.dart';

/// Result data returned by getQueuedResource.
class const GetQueuedResourceResult({
  /// The BestEffort tier.
  final Map<String, dynamic>? bestEffort,

  /// The time when the QueuedResource was created.
  final String? createTime,

  /// The Guaranteed tier.
  final GuaranteedResponse? guaranteed,

  /// Immutable. The name of the QueuedResource.
  final String? name,

  /// The queueing policy of the QueuedRequest.
  final QueueingPolicyResponse? queueingPolicy,

  /// Name of the reservation in which the resource should be provisioned. Format: projects/{project}/locations/{zone}/reservations/{reservation}
  final String? reservationName,

  /// Optional. The Spot tier.
  final Map<String, dynamic>? spot,

  /// State of the QueuedResource request.
  final QueuedResourceStateResponse? state,

  /// Defines a TPU resource.
  final TpuResponse? tpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bestEffort': ?bestEffort,
      'createTime': ?createTime,
      'guaranteed': ?guaranteed?.toMap(),
      'name': ?name,
      'queueingPolicy': ?queueingPolicy?.toMap(),
      'reservationName': ?reservationName,
      'spot': ?spot,
      'state': ?state?.toMap(),
      'tpu': ?tpu?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bestEffort: pulumi.decodeOptional(
        map['bestEffort'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      guaranteed: pulumi.decodeNullableObject(
        map['guaranteed'],
        GuaranteedResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      queueingPolicy: pulumi.decodeNullableObject(
        map['queueingPolicy'],
        QueueingPolicyResponse.fromMap,
      ),
      reservationName: pulumi.decodeOptional(
        map['reservationName'],
        pulumi.decodeString,
      ),
      spot: pulumi.decodeOptional(
        map['spot'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      state: pulumi.decodeNullableObject(
        map['state'],
        QueuedResourceStateResponse.fromMap,
      ),
      tpu: pulumi.decodeNullableObject(map['tpu'], TpuResponse.fromMap),
    );
  }
}
