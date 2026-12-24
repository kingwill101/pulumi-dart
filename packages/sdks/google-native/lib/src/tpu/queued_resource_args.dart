// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'guaranteed.dart';
import 'queueing_policy.dart';
import 'tpu.dart';

/// {@template pulumi_tpu_v2alpha1_queued_resource_args_doc}
/// The set of arguments for QueuedResource.
/// {@endtemplate}
/// {@macro pulumi_tpu_v2alpha1_queued_resource_args_doc}
class const QueuedResourceArgs({
  /// The BestEffort tier.
  final pulumi.Input<Map<String, dynamic>?>? bestEffort,

  /// The Guaranteed tier.
  final pulumi.Input<Guaranteed?>? guaranteed,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// The unqualified resource name. Should follow the `^[A-Za-z0-9_.~+%-]+$` regex format.
  final pulumi.Input<String?>? queuedResourceId,

  /// The queueing policy of the QueuedRequest.
  final pulumi.Input<QueueingPolicy?>? queueingPolicy,

  /// Idempotent request UUID.
  final pulumi.Input<String?>? requestId,

  /// Name of the reservation in which the resource should be provisioned. Format: projects/{project}/locations/{zone}/reservations/{reservation}
  final pulumi.Input<String?>? reservationName,

  /// Optional. The Spot tier.
  final pulumi.Input<Map<String, dynamic>?>? spot,

  /// Defines a TPU resource.
  final pulumi.Input<Tpu?>? tpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bestEffort': ?bestEffort,
      'guaranteed':
          ?pulumi.Input.mapOptionalInputValue<Guaranteed, Map<String, dynamic>>(
            guaranteed,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'project': ?project,
      'queuedResourceId': ?queuedResourceId,
      'queueingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            QueueingPolicy,
            Map<String, dynamic>
          >(queueingPolicy, (value) => value.toMap()),
      'requestId': ?requestId,
      'reservationName': ?reservationName,
      'spot': ?spot,
      'tpu': ?pulumi.Input.mapOptionalInputValue<Tpu, Map<String, dynamic>>(
        tpu,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bestEffort: pulumi.decodeOptionalInput(
        map['bestEffort'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      guaranteed: pulumi.decodeOptionalObjectInput(
        map['guaranteed'],
        Guaranteed.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      queuedResourceId: pulumi.decodeOptionalInput(
        map['queuedResourceId'],
        pulumi.decodeString,
      ),
      queueingPolicy: pulumi.decodeOptionalObjectInput(
        map['queueingPolicy'],
        QueueingPolicy.fromMap,
      ),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      reservationName: pulumi.decodeOptionalInput(
        map['reservationName'],
        pulumi.decodeString,
      ),
      spot: pulumi.decodeOptionalInput(
        map['spot'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      tpu: pulumi.decodeOptionalObjectInput(map['tpu'], Tpu.fromMap),
    );
  }
}
