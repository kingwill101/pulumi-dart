import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_file_source.dart';

/// {@template pulumi_index_get_file_get_file_args_doc}
/// Arguments for getFile.
/// {@endtemplate}
/// {@macro pulumi_index_get_file_get_file_args_doc}
class const GetFileArgs({
  /// Boolean flag indicating whether symbolically linked directories should be excluded during the creation of the archive. Defaults to `false`.
  final pulumi.Input<bool?>? excludeSymlinkDirectories,

  /// Specify files/directories to ignore when reading the `sourceDir`. Supports glob file matching patterns including doublestar/globstar (`**`) patterns.
  final pulumi.Input<List<String>?>? excludes,

  /// String that specifies the octal file mode for all archived files. For example: `"0666"`. Setting this will ensure that cross platform usage of this module will not vary the modes of archived files (and ultimately checksums) resulting in more deterministic behavior.
  final pulumi.Input<String?>? outputFileMode,

  /// The output of the archive file.
  required final pulumi.Input<String> outputPath,

  /// Add only this content to the archive with `sourceContentFilename` as the filename. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceContent,

  /// Set this as the filename when using `sourceContent`. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceContentFilename,

  /// Package entire contents of this directory into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceDir,

  /// Package this file into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceFile,

  /// Specifies attributes of a single source file to include into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<List<GetFileSource>?>? sources,

  /// The type of archive to generate. NOTE: `zip` and `tar.gz` is supported.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeSymlinkDirectories': ?excludeSymlinkDirectories,
      'excludes': ?excludes,
      'outputFileMode': ?outputFileMode,
      'outputPath': outputPath,
      'sourceContent': ?sourceContent,
      'sourceContentFilename': ?sourceContentFilename,
      'sourceDir': ?sourceDir,
      'sourceFile': ?sourceFile,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetFileSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<GetFileSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeSymlinkDirectories: pulumi.decodeOptionalInput(
        map['excludeSymlinkDirectories'],
        pulumi.decodeBool,
      ),
      excludes: pulumi.decodeOptionalInput(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputFileMode: pulumi.decodeOptionalInput(
        map['outputFileMode'],
        pulumi.decodeString,
      ),
      outputPath: pulumi.decodeInput(map['outputPath'], pulumi.decodeString),
      sourceContent: pulumi.decodeOptionalInput(
        map['sourceContent'],
        pulumi.decodeString,
      ),
      sourceContentFilename: pulumi.decodeOptionalInput(
        map['sourceContentFilename'],
        pulumi.decodeString,
      ),
      sourceDir: pulumi.decodeOptionalInput(
        map['sourceDir'],
        pulumi.decodeString,
      ),
      sourceFile: pulumi.decodeOptionalInput(
        map['sourceFile'],
        pulumi.decodeString,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, GetFileSource.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
