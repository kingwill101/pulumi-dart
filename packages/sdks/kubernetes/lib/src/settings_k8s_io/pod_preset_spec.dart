// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/env_from_source.dart';
import '../core/env_var.dart';
import '../core/volume.dart';
import '../core/volume_mount.dart';
import '../meta/label_selector.dart';

/// PodPresetSpec is a description of a pod preset.
class const PodPresetSpec({
  /// Env defines the collection of EnvVar to inject into containers.
  final pulumi.Input<List<EnvVar>?>? env,

  /// EnvFrom defines the collection of EnvFromSource to inject into containers.
  final pulumi.Input<List<EnvFromSource>?>? envFrom,

  /// Selector is a label query over a set of resources, in this case pods. Required.
  final pulumi.Input<LabelSelector?>? selector,

  /// VolumeMounts defines the collection of VolumeMount to inject into containers.
  final pulumi.Input<List<VolumeMount>?>? volumeMounts,

  /// Volumes defines the collection of Volume to inject into the pod.
  final pulumi.Input<List<Volume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvVar>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) => pulumi.Input.encodeList<EnvVar, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'envFrom':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvFromSource>,
            List<Map<String, dynamic>>
          >(
            envFrom,
            (value) =>
                pulumi.Input.encodeList<EnvFromSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'selector':
          ?pulumi.Input.mapOptionalInputValue<
            LabelSelector,
            Map<String, dynamic>
          >(selector, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<VolumeMount, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<Volume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) => pulumi.Input.encodeList<Volume, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, EnvVar.fromMap),
      ),
      envFrom: pulumi.decodeOptionalInput(
        map['envFrom'],
        (value) => pulumi.decodeObjectList(value, EnvFromSource.fromMap),
      ),
      selector: pulumi.decodeOptionalObjectInput(
        map['selector'],
        LabelSelector.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(value, VolumeMount.fromMap),
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, Volume.fromMap),
      ),
    );
  }
}
