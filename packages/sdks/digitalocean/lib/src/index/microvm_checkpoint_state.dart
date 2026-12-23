// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'microvm_checkpoint_size.dart';
import 'microvm_checkpoint_source.dart';

/// Input properties used for looking up and filtering MicrovmCheckpoint resources.
class MicrovmCheckpointState {
  /// The date and time the checkpoint was created.
  final pulumi.Input<String?>? createdAt;
  /// The size of the persisted disk image in bytes.
  final pulumi.Input<int?>? diskBytes;
  /// Why the checkpoint failed. Set only when `status` is `CHECKPOINT_FAILED`; the same reason is shown in the error when a create fails.
  final pulumi.Input<String?>? failureReason;
  /// The size of the persisted memory image in bytes.
  final pulumi.Input<int?>? memoryBytes;
  /// The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? microvmId;
  /// The name of the MicroVM the checkpoint was captured from. Empty for a checkpoint prepared from an image.
  final pulumi.Input<String?>? microvmName;
  /// A name for the checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? name;
  /// The image the checkpoint was prepared from. Empty for a checkpoint captured from a MicroVM.
  final pulumi.Input<String?>? ociRef;
  /// The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? region;
  /// The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<List<MicrovmCheckpointSize>?>? sizes;
  /// The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  final pulumi.Input<MicrovmCheckpointSource?>? source;
  /// The status of the checkpoint, such as `CHECKPOINT_AVAILABLE`.
  final pulumi.Input<String?>? status;

  /// Creates a new [MicrovmCheckpointState].
  /// [createdAt] The date and time the checkpoint was created.
  /// [diskBytes] The size of the persisted disk image in bytes.
  /// [failureReason] Why the checkpoint failed. Set only when `status` is `CHECKPOINT_FAILED`; the same reason is shown in the error when a create fails.
  /// [memoryBytes] The size of the persisted memory image in bytes.
  /// [microvmId] The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  /// [microvmName] The name of the MicroVM the checkpoint was captured from. Empty for a checkpoint prepared from an image.
  /// [name] A name for the checkpoint. Changing this forces a new checkpoint.
  /// [ociRef] The image the checkpoint was prepared from. Empty for a checkpoint captured from a MicroVM.
  /// [region] The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  /// [sizes] The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  /// [source] The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  /// [status] The status of the checkpoint, such as `CHECKPOINT_AVAILABLE`.
  const MicrovmCheckpointState({
    this.createdAt,
    this.diskBytes,
    this.failureReason,
    this.memoryBytes,
    this.microvmId,
    this.microvmName,
    this.name,
    this.ociRef,
    this.region,
    this.sizes,
    this.source,
    this.status,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'diskBytes': ?diskBytes,
      'failureReason': ?failureReason,
      'memoryBytes': ?memoryBytes,
      'microvmId': ?microvmId,
      'microvmName': ?microvmName,
      'name': ?name,
      'ociRef': ?ociRef,
      'region': ?region,
      'sizes': ?pulumi.Input.mapOptionalInputValue<List<MicrovmCheckpointSize>, List<Map<String, dynamic>>>(sizes, (value) => pulumi.Input.encodeList<MicrovmCheckpointSize, Map<String, dynamic>>(value, (value) => value.toMap())),
      'source': ?pulumi.Input.mapOptionalInputValue<MicrovmCheckpointSource, Map<String, dynamic>>(source, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory MicrovmCheckpointState.fromMap(Map<String, dynamic> map) {
    return MicrovmCheckpointState(
      createdAt: (() { final guardedValue = map['createdAt']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      diskBytes: (() { final guardedValue = map['diskBytes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      failureReason: (() { final guardedValue = map['failureReason']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      memoryBytes: (() { final guardedValue = map['memoryBytes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(guardedValue)); })(),
      microvmId: (() { final guardedValue = map['microvmId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      microvmName: (() { final guardedValue = map['microvmName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      ociRef: (() { final guardedValue = map['ociRef']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      sizes: (() { final guardedValue = map['sizes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<MicrovmCheckpointSize>(guardedValue, (value) => MicrovmCheckpointSize.fromMap((value as Map).cast<String, dynamic>()))); })(),
      source: (() { final guardedValue = map['source']; if (guardedValue == null) return null; return pulumi.Input.fromValue(MicrovmCheckpointSource.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      status: (() { final guardedValue = map['status']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
