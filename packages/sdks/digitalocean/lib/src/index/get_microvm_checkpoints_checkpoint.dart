// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_microvm_checkpoints_checkpoint_size.dart';

class const GetMicrovmCheckpointsCheckpoint({
  /// The date and time the checkpoint was created.
  required final pulumi.Input<String> createdAt,

  /// The size of the persisted disk image in bytes.
  required final pulumi.Input<int> diskBytes,

  /// Why the checkpoint failed. Set only when `status` is `CHECKPOINT_FAILED`.
  required final pulumi.Input<String> failureReason,

  /// The ID of the checkpoint.
  required final pulumi.Input<String> id,

  /// The size of the persisted memory image in bytes.
  required final pulumi.Input<int> memoryBytes,

  /// Only return checkpoints captured from this MicroVM.
  required final pulumi.Input<String> microvmId,

  /// The name of the MicroVM the checkpoint was captured from. Empty for a checkpoint prepared from an image.
  required final pulumi.Input<String> microvmName,

  /// The name of the checkpoint.
  required final pulumi.Input<String> name,

  /// The image the checkpoint was prepared from. Empty for a checkpoint captured from a MicroVM.
  required final pulumi.Input<String> ociRef,

  /// The slug of the region the checkpoint is stored in.
  required final pulumi.Input<String> region,

  /// The size a MicroVM restored from this checkpoint inherits (`cpu`, `memory`, `disk`). Empty when the checkpoint does not record one.
  required final pulumi.Input<List<GetMicrovmCheckpointsCheckpointSize>> sizes,

  /// The status of the checkpoint, such as `CHECKPOINT_AVAILABLE`.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'diskBytes': diskBytes,
      'failureReason': failureReason,
      'id': id,
      'memoryBytes': memoryBytes,
      'microvmId': microvmId,
      'microvmName': microvmName,
      'name': name,
      'ociRef': ociRef,
      'region': region,
      'sizes':
          pulumi.Input.mapInputValue<
            List<GetMicrovmCheckpointsCheckpointSize>,
            List<Map<String, dynamic>>
          >(
            sizes,
            (value) =>
                pulumi.Input.encodeList<
                  GetMicrovmCheckpointsCheckpointSize,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      diskBytes: pulumi.decodeInput(map['diskBytes'], pulumi.decodeInt),
      failureReason: pulumi.decodeInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      memoryBytes: pulumi.decodeInput(map['memoryBytes'], pulumi.decodeInt),
      microvmId: pulumi.decodeInput(map['microvmId'], pulumi.decodeString),
      microvmName: pulumi.decodeInput(map['microvmName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ociRef: pulumi.decodeInput(map['ociRef'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      sizes: pulumi.decodeInput(
        map['sizes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetMicrovmCheckpointsCheckpointSize.fromMap,
        ),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
