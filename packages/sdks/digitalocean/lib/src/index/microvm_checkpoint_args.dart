// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'microvm_checkpoint_size.dart';
import 'microvm_checkpoint_source.dart';

/// {@template pulumi_index_microvm_checkpoint_microvm_checkpoint_args_doc}
/// The set of arguments for MicrovmCheckpoint.
/// {@endtemplate}
/// {@macro pulumi_index_microvm_checkpoint_microvm_checkpoint_args_doc}
class const MicrovmCheckpointArgs({
  /// The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? microvmId,

  /// A name for the checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? name,

  /// The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? region,

  /// The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<List<MicrovmCheckpointSize>?>? sizes,

  /// The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  final pulumi.Input<MicrovmCheckpointSource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microvmId': ?microvmId,
      'name': ?name,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      microvmId: pulumi.decodeOptionalInput(
        map['microvmId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
    );
  }
}
