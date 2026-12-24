// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/env_from_source_patch.dart';
import '../core/env_var_patch.dart';
import '../core/volume_mount_patch.dart';
import '../core/volume_patch.dart';
import '../meta/label_selector_patch.dart';

/// PodPresetSpec is a description of a pod preset.
class const PodPresetSpecPatch({
  /// Env defines the collection of EnvVar to inject into containers.
  final pulumi.Input<List<EnvVarPatch>?>? env,

  /// EnvFrom defines the collection of EnvFromSource to inject into containers.
  final pulumi.Input<List<EnvFromSourcePatch>?>? envFrom,

  /// Selector is a label query over a set of resources, in this case pods. Required.
  final pulumi.Input<LabelSelectorPatch?>? selector,

  /// VolumeMounts defines the collection of VolumeMount to inject into containers.
  final pulumi.Input<List<VolumeMountPatch>?>? volumeMounts,

  /// Volumes defines the collection of Volume to inject into the pod.
  final pulumi.Input<List<VolumePatch>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvVarPatch>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<EnvVarPatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'envFrom':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvFromSourcePatch>,
            List<Map<String, dynamic>>
          >(
            envFrom,
            (value) =>
                pulumi.Input.encodeList<
                  EnvFromSourcePatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelectorPatch,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMountPatch>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<VolumeMountPatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumePatch>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumePatch, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeObjectList(value, EnvVarPatch.fromMap),
      ),
      envFrom: pulumi.decodeOptionalInput(
        map['envFrom'],
        (value) => pulumi.decodeObjectList(value, EnvFromSourcePatch.fromMap),
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelectorPatch.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMountPatch.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumePatch.fromMap),
      ),
    );
  }
}
