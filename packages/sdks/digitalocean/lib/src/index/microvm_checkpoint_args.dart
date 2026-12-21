// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'microvm_checkpoint_size.dart';
import 'microvm_checkpoint_source.dart';

/// {@template pulumi_index_microvm_checkpoint_microvm_checkpoint_args_doc}
/// The set of arguments for MicrovmCheckpoint.
/// {@endtemplate}
/// {@macro pulumi_index_microvm_checkpoint_microvm_checkpoint_args_doc}
class MicrovmCheckpointArgs {
  /// The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? microvmId;
  /// A name for the checkpoint. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? name;
  /// The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<String?>? region;
  /// The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  final pulumi.Input<List<MicrovmCheckpointSize>?>? sizes;
  /// The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  final pulumi.Input<MicrovmCheckpointSource?>? source;

  /// Creates a new [MicrovmCheckpointArgs].
  /// [microvmId] The ID of the running MicroVM to checkpoint. Changing this forces a new checkpoint.
  /// [name] A name for the checkpoint. Changing this forces a new checkpoint.
  /// [region] The slug of the region to prepare the checkpoint in, such as `nyc3`. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  /// [sizes] The size MicroVMs created from the checkpoint get. Required with `source`, and not allowed with `microvmId`. Changing this forces a new checkpoint.
  /// [source] The container image to prepare the checkpoint from. The image is pulled and unpacked but not started.
  const MicrovmCheckpointArgs({
    this.microvmId,
    this.name,
    this.region,
    this.sizes,
    this.source,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'microvmId': ?microvmId,
      'name': ?name,
      'region': ?region,
      'sizes': ?pulumi.Input.mapOptionalInputValue<List<MicrovmCheckpointSize>, List<Map<String, dynamic>>>(sizes, (value) => pulumi.Input.encodeList<MicrovmCheckpointSize, Map<String, dynamic>>(value, (value) => value.toMap())),
      'source': ?pulumi.Input.mapOptionalInputValue<MicrovmCheckpointSource, Map<String, dynamic>>(source, (value) => value.toMap()),
    };
  }

  factory MicrovmCheckpointArgs.fromMap(Map<String, dynamic> map) {
    return MicrovmCheckpointArgs(
      microvmId: (() { final guardedValue = map['microvmId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      region: (() { final guardedValue = map['region']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      sizes: (() { final guardedValue = map['sizes']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<MicrovmCheckpointSize>(guardedValue, (value) => MicrovmCheckpointSize.fromMap((value as Map).cast<String, dynamic>()))); })(),
      source: (() { final guardedValue = map['source']; if (guardedValue == null) return null; return pulumi.Input.fromValue(MicrovmCheckpointSource.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
