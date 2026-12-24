// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_worker_version_get_worker_version_args_doc}
/// Arguments for getWorkerVersion.
/// {@endtemplate}
/// {@macro pulumi_index_get_worker_version_get_worker_version_args_doc}
class const GetWorkerVersionArgs({
  /// Identifier.
  required final pulumi.Input<String> accountId,

  /// Whether to include the `modules` property of the version in the response, which contains code and sourcemap content and may add several megabytes to the response size.
  /// Available values: "modules".
  final pulumi.Input<String?>? include,

  /// Identifier for the version, which can be a UUID, a UUID prefix (minimum length 8), or the literal "latest" to operate on the most recently created version.
  required final pulumi.Input<String> versionId,

  /// Identifier for the Worker, which can be ID or name.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'include': ?include,
      'versionId': versionId,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      include: pulumi.decodeOptionalInput(map['include'], pulumi.decodeString),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
