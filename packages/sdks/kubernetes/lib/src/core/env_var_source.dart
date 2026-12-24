// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_map_key_selector.dart';
import 'file_key_selector.dart';
import 'object_field_selector.dart';
import 'resource_field_selector.dart';
import 'secret_key_selector.dart';

/// EnvVarSource represents a source for the value of an EnvVar.
class const EnvVarSource({
  /// Selects a key of a ConfigMap.
  final pulumi.Input<ConfigMapKeySelector?>? configMapKeyRef,

  /// Selects a field of the pod: supports metadata.name, metadata.namespace, `metadata.labels['&lt;KEY&gt;']`, `metadata.annotations['&lt;KEY&gt;']`, spec.nodeName, spec.serviceAccountName, status.hostIP, status.podIP, status.podIPs.
  final pulumi.Input<ObjectFieldSelector?>? fieldRef,

  /// FileKeyRef selects a key of the env file. Requires the EnvFiles feature gate to be enabled.
  final pulumi.Input<FileKeySelector?>? fileKeyRef,

  /// Selects a resource of the container: only resources limits and requests (limits.cpu, limits.memory, limits.ephemeral-storage, requests.cpu, requests.memory and requests.ephemeral-storage) are currently supported.
  final pulumi.Input<ResourceFieldSelector?>? resourceFieldRef,

  /// Selects a key of a secret in the pod's namespace
  final pulumi.Input<SecretKeySelector?>? secretKeyRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configMapKeyRef':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMapKeySelector,
            Map<String, dynamic>
          >(configMapKeyRef, (value) => value.toMap()),
      'fieldRef':
          ?pulumi.Input.mapOptionalInputValue<
            ObjectFieldSelector,
            Map<String, dynamic>
          >(fieldRef, (value) => value.toMap()),
      'fileKeyRef':
          ?pulumi.Input.mapOptionalInputValue<
            FileKeySelector,
            Map<String, dynamic>
          >(fileKeyRef, (value) => value.toMap()),
      'resourceFieldRef':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceFieldSelector,
            Map<String, dynamic>
          >(resourceFieldRef, (value) => value.toMap()),
      'secretKeyRef':
          ?pulumi.Input.mapOptionalInputValue<
            SecretKeySelector,
            Map<String, dynamic>
          >(secretKeyRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configMapKeyRef: pulumi.decodeOptionalObjectInput(
        map['configMapKeyRef'],
        ConfigMapKeySelector.fromMap,
      ),
      fieldRef: pulumi.decodeOptionalObjectInput(
        map['fieldRef'],
        ObjectFieldSelector.fromMap,
      ),
      fileKeyRef: pulumi.decodeOptionalObjectInput(
        map['fileKeyRef'],
        FileKeySelector.fromMap,
      ),
      resourceFieldRef: pulumi.decodeOptionalObjectInput(
        map['resourceFieldRef'],
        ResourceFieldSelector.fromMap,
      ),
      secretKeyRef: pulumi.decodeOptionalObjectInput(
        map['secretKeyRef'],
        SecretKeySelector.fromMap,
      ),
    );
  }
}
