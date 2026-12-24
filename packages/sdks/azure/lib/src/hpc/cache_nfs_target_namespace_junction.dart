// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CacheNfsTargetNamespaceJunction({
  /// The name of the access policy applied to this target. Defaults to `default`.
  final pulumi.Input<String?>? accessPolicyName,

  /// The client-facing file path of this NFS target within the HPC Cache NFS Target.
  required final pulumi.Input<String> namespacePath,

  /// The NFS export of this NFS target within the HPC Cache NFS Target.
  required final pulumi.Input<String> nfsExport,

  /// The relative subdirectory path from the `nfsExport` to map to the `namespacePath`. Defaults to `""`, in which case the whole `nfsExport` is exported.
  final pulumi.Input<String?>? targetPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPolicyName': ?accessPolicyName,
      'namespacePath': namespacePath,
      'nfsExport': nfsExport,
      'targetPath': ?targetPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPolicyName: pulumi.decodeOptionalInput(
        map['accessPolicyName'],
        pulumi.decodeString,
      ),
      namespacePath: pulumi.decodeInput(
        map['namespacePath'],
        pulumi.decodeString,
      ),
      nfsExport: pulumi.decodeInput(map['nfsExport'], pulumi.decodeString),
      targetPath: pulumi.decodeOptionalInput(
        map['targetPath'],
        pulumi.decodeString,
      ),
    );
  }
}
