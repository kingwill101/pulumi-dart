// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesruntime_storage_class_args_doc}
/// The set of arguments for StorageClass.
/// {@endtemplate}
/// {@macro pulumi_kubernetesruntime_storage_class_args_doc}
class const StorageClassArgs({
  /// The access mode: [ReadWriteOnce, ReadWriteMany] or [ReadWriteOnce]
  final pulumi.Input<List<dynamic>?>? accessModes,

  /// Volume can be expanded or not
  final pulumi.Input<dynamic>? allowVolumeExpansion,

  /// Allow single data node failure
  final pulumi.Input<dynamic>? dataResilience,

  /// Failover speed: NA, Slow, Fast
  final pulumi.Input<dynamic>? failoverSpeed,

  /// Limitations of the storage class
  final pulumi.Input<List<String>?>? limitations,

  /// Additional mount options
  final pulumi.Input<List<String>?>? mountOptions,

  /// Performance tier
  final pulumi.Input<dynamic>? performance,

  /// Selection priority when multiple storage classes meet the criteria. 0: Highest, -1: Never use
  final pulumi.Input<double?>? priority,

  /// Provisioner name
  final pulumi.Input<String?>? provisioner,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the the storage class
  final pulumi.Input<String?>? storageClassName,

  /// Properties of the StorageClass
  required final pulumi.Input<dynamic> typeProperties,

  /// Binding mode of volumes: Immediate, WaitForFirstConsumer
  final pulumi.Input<dynamic>? volumeBindingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessModes': ?accessModes,
      'allowVolumeExpansion': ?allowVolumeExpansion,
      'dataResilience': ?dataResilience,
      'failoverSpeed': ?failoverSpeed,
      'limitations': ?limitations,
      'mountOptions': ?mountOptions,
      'performance': ?performance,
      'priority': ?priority,
      'provisioner': ?provisioner,
      'resourceUri': resourceUri,
      'storageClassName': ?storageClassName,
      'typeProperties': typeProperties,
      'volumeBindingMode': ?volumeBindingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessModes: pulumi.decodeOptionalInput(
        map['accessModes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      allowVolumeExpansion: pulumi.decodeOptionalInput(
        map['allowVolumeExpansion'],
        (value) => value,
      ),
      dataResilience: pulumi.decodeOptionalInput(
        map['dataResilience'],
        (value) => value,
      ),
      failoverSpeed: pulumi.decodeOptionalInput(
        map['failoverSpeed'],
        (value) => value,
      ),
      limitations: pulumi.decodeOptionalInput(
        map['limitations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mountOptions: pulumi.decodeOptionalInput(
        map['mountOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      performance: pulumi.decodeOptionalInput(
        map['performance'],
        (value) => value,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      provisioner: pulumi.decodeOptionalInput(
        map['provisioner'],
        pulumi.decodeString,
      ),
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      storageClassName: pulumi.decodeOptionalInput(
        map['storageClassName'],
        pulumi.decodeString,
      ),
      typeProperties: pulumi.decodeInput(
        map['typeProperties'],
        (value) => value,
      ),
      volumeBindingMode: pulumi.decodeOptionalInput(
        map['volumeBindingMode'],
        (value) => value,
      ),
    );
  }
}
