// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_get_file_get_file_args_doc}
/// Arguments for getFile.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_get_file_get_file_args_doc}
class const GetFileArgs({
  /// The Artifact Registry file ID. For Generic repositories this is `&lt;package&gt;:&lt;version&gt;:&lt;filename&gt;`; for other formats refer to the file listing in the API. Slashes and other reserved characters are URL-encoded by the provider.
  required final pulumi.Input<String> fileId,

  /// The location of the repository.
  required final pulumi.Input<String> location,

  /// Local filesystem path where the downloaded bytes are written. Parent directories are created if missing.
  required final pulumi.Input<String> outputPath,

  /// If `true` (default), the file at `outputPath` is always downloaded and overwritten on every read. If `false`, the download is skipped when the file already exists at `outputPath` and the Artifact Registry-reported hash matches the hash from the previous read — useful for large files that rarely change, to avoid re-downloading on every `plan`/`apply`.
  final pulumi.Input<bool?>? overwrite,

  /// The project in which the repository lives. Defaults to the provider project.
  final pulumi.Input<String?>? project,

  /// The ID of the repository.
  required final pulumi.Input<String> repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileId': fileId,
      'location': location,
      'outputPath': outputPath,
      'overwrite': ?overwrite,
      'project': ?project,
      'repositoryId': repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileId: pulumi.decodeInput(map['fileId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      outputPath: pulumi.decodeInput(map['outputPath'], pulumi.decodeString),
      overwrite: pulumi.decodeOptionalInput(
        map['overwrite'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
