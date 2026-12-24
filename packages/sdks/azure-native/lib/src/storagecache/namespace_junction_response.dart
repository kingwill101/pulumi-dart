// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A namespace junction.
class NamespaceJunctionResponse {
  /// Namespace path on a cache for a Storage Target.
  final pulumi.Input<String?>? namespacePath;

  /// Name of the access policy applied to this junction.
  final pulumi.Input<String?>? nfsAccessPolicy;

  /// NFS export where targetPath exists.
  final pulumi.Input<String?>? nfsExport;

  /// Path in Storage Target to which namespacePath points.
  final pulumi.Input<String?>? targetPath;

  /// Creates a new [NamespaceJunctionResponse].
  /// [namespacePath] Namespace path on a cache for a Storage Target.
  /// [nfsAccessPolicy] Name of the access policy applied to this junction.
  /// [nfsExport] NFS export where targetPath exists.
  /// [targetPath] Path in Storage Target to which namespacePath points.
  new({
    this.namespacePath,
    pulumi.Input<String?>? nfsAccessPolicy,
    this.nfsExport,
    this.targetPath,
  }) : nfsAccessPolicy = nfsAccessPolicy ?? pulumi.Input.fromValue('default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namespacePath': ?namespacePath,
      'nfsAccessPolicy': ?nfsAccessPolicy,
      'nfsExport': ?nfsExport,
      'targetPath': ?targetPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespacePath: pulumi.decodeOptionalInput(
        map['namespacePath'],
        pulumi.decodeString,
      ),
      nfsAccessPolicy: pulumi.decodeOptionalInput(
        map['nfsAccessPolicy'],
        pulumi.decodeString,
      ),
      nfsExport: pulumi.decodeOptionalInput(
        map['nfsExport'],
        pulumi.decodeString,
      ),
      targetPath: pulumi.decodeOptionalInput(
        map['targetPath'],
        pulumi.decodeString,
      ),
    );
  }
}
