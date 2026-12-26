import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_source.dart';

/// Input properties used for looking up and filtering File resources.
class const FileState({
  /// Boolean flag indicating whether symbolically linked directories should be excluded during the creation of the archive. Defaults to `false`.
  final pulumi.Input<bool?>? excludeSymlinkDirectories,

  /// Specify files/directories to ignore when reading the `sourceDir`. Supports glob file matching patterns including doublestar/globstar (`**`) patterns.
  final pulumi.Input<List<String>?>? excludes,

  /// Base64 Encoded SHA256 checksum of output file
  final pulumi.Input<String?>? outputBase64sha256,

  /// Base64 Encoded SHA512 checksum of output file
  final pulumi.Input<String?>? outputBase64sha512,

  /// String that specifies the octal file mode for all archived files. For example: `"0666"`. Setting this will ensure that cross platform usage of this module will not vary the modes of archived files (and ultimately checksums) resulting in more deterministic behavior.
  final pulumi.Input<String?>? outputFileMode,

  /// MD5 of output file
  final pulumi.Input<String?>? outputMd5,

  /// The output of the archive file.
  final pulumi.Input<String?>? outputPath,

  /// SHA1 checksum of output file
  final pulumi.Input<String?>? outputSha,

  /// SHA256 checksum of output file
  final pulumi.Input<String?>? outputSha256,

  /// SHA512 checksum of output file
  final pulumi.Input<String?>? outputSha512,

  /// The byte size of the output archive file.
  final pulumi.Input<int?>? outputSize,

  /// Add only this content to the archive with `sourceContentFilename` as the filename. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceContent,

  /// Set this as the filename when using `sourceContent`. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceContentFilename,

  /// Package entire contents of this directory into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceDir,

  /// Package this file into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<String?>? sourceFile,

  /// Specifies attributes of a single source file to include into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final pulumi.Input<List<FileSource>?>? sources,

  /// The type of archive to generate. NOTE: `zip` and `tar.gz` is supported.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeSymlinkDirectories': ?excludeSymlinkDirectories,
      'excludes': ?excludes,
      'outputBase64sha256': ?outputBase64sha256,
      'outputBase64sha512': ?outputBase64sha512,
      'outputFileMode': ?outputFileMode,
      'outputMd5': ?outputMd5,
      'outputPath': ?outputPath,
      'outputSha': ?outputSha,
      'outputSha256': ?outputSha256,
      'outputSha512': ?outputSha512,
      'outputSize': ?outputSize,
      'sourceContent': ?sourceContent,
      'sourceContentFilename': ?sourceContentFilename,
      'sourceDir': ?sourceDir,
      'sourceFile': ?sourceFile,
      'sources':
          ?pulumi.Input.mapOptionalInputValue<
            List<FileSource>,
            List<Map<String, dynamic>>
          >(
            sources,
            (value) =>
                pulumi.Input.encodeList<FileSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'type': ?type,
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
      outputBase64sha256: pulumi.decodeOptionalInput(
        map['outputBase64sha256'],
        pulumi.decodeString,
      ),
      outputBase64sha512: pulumi.decodeOptionalInput(
        map['outputBase64sha512'],
        pulumi.decodeString,
      ),
      outputFileMode: pulumi.decodeOptionalInput(
        map['outputFileMode'],
        pulumi.decodeString,
      ),
      outputMd5: pulumi.decodeOptionalInput(
        map['outputMd5'],
        pulumi.decodeString,
      ),
      outputPath: pulumi.decodeOptionalInput(
        map['outputPath'],
        pulumi.decodeString,
      ),
      outputSha: pulumi.decodeOptionalInput(
        map['outputSha'],
        pulumi.decodeString,
      ),
      outputSha256: pulumi.decodeOptionalInput(
        map['outputSha256'],
        pulumi.decodeString,
      ),
      outputSha512: pulumi.decodeOptionalInput(
        map['outputSha512'],
        pulumi.decodeString,
      ),
      outputSize: pulumi.decodeOptionalInput(
        map['outputSize'],
        pulumi.decodeInt,
      ),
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
        (value) => pulumi.decodeObjectList(value, FileSource.fromMap),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
