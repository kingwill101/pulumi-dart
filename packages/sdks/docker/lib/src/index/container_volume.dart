// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerVolume({
  /// The path in the container where the volume will be mounted.
  final pulumi.Input<String?>? containerPath,

  /// The container where the volume is coming from.
  final pulumi.Input<String?>? fromContainer,

  /// The path on the host where the volume is coming from. If `hostPath` is set, it takes precedence over `volumeName`.
  final pulumi.Input<String?>? hostPath,

  /// If `true`, this volume will be readonly. Defaults to `false`.
  final pulumi.Input<bool?>? readOnly,

  /// SELinux relabel mode for bind mounts. Supported values are `z` and `Z`.
  final pulumi.Input<String?>? selinuxRelabel,

  /// The name of the docker volume which should be mounted. Ignored when `hostPath` is set.
  final pulumi.Input<String?>? volumeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerPath': ?containerPath,
      'fromContainer': ?fromContainer,
      'hostPath': ?hostPath,
      'readOnly': ?readOnly,
      'selinuxRelabel': ?selinuxRelabel,
      'volumeName': ?volumeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerPath: pulumi.decodeOptionalInput(
        map['containerPath'],
        pulumi.decodeString,
      ),
      fromContainer: pulumi.decodeOptionalInput(
        map['fromContainer'],
        pulumi.decodeString,
      ),
      hostPath: pulumi.decodeOptionalInput(
        map['hostPath'],
        pulumi.decodeString,
      ),
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      selinuxRelabel: pulumi.decodeOptionalInput(
        map['selinuxRelabel'],
        pulumi.decodeString,
      ),
      volumeName: pulumi.decodeOptionalInput(
        map['volumeName'],
        pulumi.decodeString,
      ),
    );
  }
}
