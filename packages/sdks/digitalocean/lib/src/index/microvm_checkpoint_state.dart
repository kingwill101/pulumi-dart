// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_checkpoint_size.dart';
import 'microvm_checkpoint_source.dart';

/// Input properties used for looking up and filtering MicrovmCheckpoint resources.
class const MicrovmCheckpointState({
  /// The date and time the checkpoint was created.
  final pulumi.Input<String?>? createdAt,

  /// The size of the persisted disk image in bytes.
  final pulumi.Input<int?>? diskBytes,

  /// Why the checkpoint failed. Set only when `status` is `CHECKPOINT_FAILED`; the same reason is shown in the error when a create fails.
  final pulumi.Input<String?>? failureReason,

  /// The size of the persisted memory image in bytes.
  final pulumi.Input<int?>? memoryBytes,

  /// The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? microvmId,

  /// The name of the MicroVM the checkpoint was captured from. Empty for a checkpoint prepared from an image.
  final pulumi.Input<String?>? microvmName,

  /// A name for the checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? name,

  /// The image the checkpoint was prepared from. Empty for a checkpoint captured from a MicroVM.
  final pulumi.Input<String?>? ociRef,

  /// The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? region,

  /// The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<List<MicrovmCheckpointSize>?>? sizes,

  /// The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  final pulumi.Input<MicrovmCheckpointSource?>? source,

  /// The status of the checkpoint, such as `CHECKPOINT_AVAILABLE`.
  final pulumi.Input<String?>? status,
}) {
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
      'sizes':
          ?pulumi.Input.mapOptionalInputValue<
            List<MicrovmCheckpointSize>,
            List<Map<String, dynamic>>
          >(
            sizes,
            (value) =>
                pulumi.Input.encodeList<
                  MicrovmCheckpointSize,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            MicrovmCheckpointSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      diskBytes: pulumi.decodeOptionalInput(map['diskBytes'], pulumi.decodeInt),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      memoryBytes: pulumi.decodeOptionalInput(
        map['memoryBytes'],
        pulumi.decodeInt,
      ),
      microvmId: pulumi.decodeOptionalInput(
        map['microvmId'],
        pulumi.decodeString,
      ),
      microvmName: pulumi.decodeOptionalInput(
        map['microvmName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ociRef: pulumi.decodeOptionalInput(map['ociRef'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sizes: pulumi.decodeOptionalInput(
        map['sizes'],
        (value) =>
            pulumi.decodeObjectList(value, MicrovmCheckpointSize.fromMap),
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        MicrovmCheckpointSource.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
