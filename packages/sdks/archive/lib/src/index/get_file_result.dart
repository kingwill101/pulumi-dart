import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_file_source.dart';

/// Result data returned by getFile.
class const GetFileResult({
  /// Boolean flag indicating whether symbolically linked directories should be excluded during the creation of the archive. Defaults to `false`.
  final bool? excludeSymlinkDirectories,

  /// Specify files/directories to ignore when reading the `sourceDir`. Supports glob file matching patterns including doublestar/globstar (`**`) patterns.
  final List<String>? excludes,

  /// The sha1 checksum hash of the output.
  final String? id,

  /// Base64 Encoded SHA256 checksum of output file
  final String? outputBase64sha256,

  /// Base64 Encoded SHA512 checksum of output file
  final String? outputBase64sha512,

  /// String that specifies the octal file mode for all archived files. For example: `"0666"`. Setting this will ensure that cross platform usage of this module will not vary the modes of archived files (and ultimately checksums) resulting in more deterministic behavior.
  final String? outputFileMode,

  /// MD5 of output file
  final String? outputMd5,

  /// The output of the archive file.
  final String? outputPath,

  /// SHA1 checksum of output file
  final String? outputSha,

  /// SHA256 checksum of output file
  final String? outputSha256,

  /// SHA512 checksum of output file
  final String? outputSha512,

  /// The byte size of the output archive file.
  final int? outputSize,

  /// Add only this content to the archive with `sourceContentFilename` as the filename. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final String? sourceContent,

  /// Set this as the filename when using `sourceContent`. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final String? sourceContentFilename,

  /// Package entire contents of this directory into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final String? sourceDir,

  /// Package this file into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final String? sourceFile,

  /// Specifies attributes of a single source file to include into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  final List<GetFileSource>? sources,

  /// The type of archive to generate. NOTE: `zip` and `tar.gz` is supported.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeSymlinkDirectories': ?excludeSymlinkDirectories,
      'excludes': ?excludes,
      'id': ?id,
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
      'sources': ?switch (sources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFileSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeSymlinkDirectories: pulumi.decodeOptional(
        map['excludeSymlinkDirectories'],
        pulumi.decodeBool,
      ),
      excludes: pulumi.decodeOptional(
        map['excludes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      outputBase64sha256: pulumi.decodeOptional(
        map['outputBase64sha256'],
        pulumi.decodeString,
      ),
      outputBase64sha512: pulumi.decodeOptional(
        map['outputBase64sha512'],
        pulumi.decodeString,
      ),
      outputFileMode: pulumi.decodeOptional(
        map['outputFileMode'],
        pulumi.decodeString,
      ),
      outputMd5: pulumi.decodeOptional(map['outputMd5'], pulumi.decodeString),
      outputPath: pulumi.decodeOptional(map['outputPath'], pulumi.decodeString),
      outputSha: pulumi.decodeOptional(map['outputSha'], pulumi.decodeString),
      outputSha256: pulumi.decodeOptional(
        map['outputSha256'],
        pulumi.decodeString,
      ),
      outputSha512: pulumi.decodeOptional(
        map['outputSha512'],
        pulumi.decodeString,
      ),
      outputSize: pulumi.decodeOptional(map['outputSize'], pulumi.decodeInt),
      sourceContent: pulumi.decodeOptional(
        map['sourceContent'],
        pulumi.decodeString,
      ),
      sourceContentFilename: pulumi.decodeOptional(
        map['sourceContentFilename'],
        pulumi.decodeString,
      ),
      sourceDir: pulumi.decodeOptional(map['sourceDir'], pulumi.decodeString),
      sourceFile: pulumi.decodeOptional(map['sourceFile'], pulumi.decodeString),
      sources: pulumi.decodeOptional(
        map['sources'],
        (value) => pulumi.decodeObjectList(value, GetFileSource.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
