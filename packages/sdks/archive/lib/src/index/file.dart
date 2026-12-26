import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_args.dart';
import 'file_source.dart';
import 'file_state.dart';

/// Generates an archive from content, a file, or directory of files.
class File extends pulumi.CustomResource {
  /// Boolean flag indicating whether symbolically linked directories should be excluded during the creation of the archive. Defaults to `false`.
  late final pulumi.Output<bool?> excludeSymlinkDirectories;

  /// Specify files/directories to ignore when reading the `sourceDir`. Supports glob file matching patterns including doublestar/globstar (`**`) patterns.
  late final pulumi.Output<List<String>?> excludes;

  /// Base64 Encoded SHA256 checksum of output file
  late final pulumi.Output<String> outputBase64sha256;

  /// Base64 Encoded SHA512 checksum of output file
  late final pulumi.Output<String> outputBase64sha512;

  /// String that specifies the octal file mode for all archived files. For example: `"0666"`. Setting this will ensure that cross platform usage of this module will not vary the modes of archived files (and ultimately checksums) resulting in more deterministic behavior.
  late final pulumi.Output<String?> outputFileMode;

  /// MD5 of output file
  late final pulumi.Output<String> outputMd5;

  /// The output of the archive file.
  late final pulumi.Output<String> outputPath;

  /// SHA1 checksum of output file
  late final pulumi.Output<String> outputSha;

  /// SHA256 checksum of output file
  late final pulumi.Output<String> outputSha256;

  /// SHA512 checksum of output file
  late final pulumi.Output<String> outputSha512;

  /// The byte size of the output archive file.
  late final pulumi.Output<int> outputSize;

  /// Add only this content to the archive with `sourceContentFilename` as the filename. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  late final pulumi.Output<String?> sourceContent;

  /// Set this as the filename when using `sourceContent`. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  late final pulumi.Output<String?> sourceContentFilename;

  /// Package entire contents of this directory into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  late final pulumi.Output<String?> sourceDir;

  /// Package this file into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  late final pulumi.Output<String?> sourceFile;

  /// Specifies attributes of a single source file to include into the archive. One and only one of `source`, `sourceContentFilename` (with `sourceContent`), `sourceFile`, or `sourceDir` must be specified.
  late final pulumi.Output<List<FileSource>?> sources;

  /// The type of archive to generate. NOTE: `zip` and `tar.gz` is supported.
  late final pulumi.Output<String> type;

  /// Creates a new [File].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [File]. {@macro pulumi_index_file_file_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  File(String name, {FileArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'archive:index/file:File',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '0.5.5',
          pluginDownloadURL: 'github://api.github.com/pulumi/pulumi-archive',
        ).merge(options),
      ) {
    excludeSymlinkDirectories = registerOutput<bool?>(
      'excludeSymlinkDirectories',
    );
    excludes = registerOutput<List<String>?>(
      'excludes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    outputBase64sha256 = registerOutput<String>('outputBase64sha256');
    outputBase64sha512 = registerOutput<String>('outputBase64sha512');
    outputFileMode = registerOutput<String?>('outputFileMode');
    outputMd5 = registerOutput<String>('outputMd5');
    outputPath = registerOutput<String>('outputPath');
    outputSha = registerOutput<String>('outputSha');
    outputSha256 = registerOutput<String>('outputSha256');
    outputSha512 = registerOutput<String>('outputSha512');
    outputSize = registerOutput<int>('outputSize');
    sourceContent = registerOutput<String?>('sourceContent');
    sourceContentFilename = registerOutput<String?>('sourceContentFilename');
    sourceDir = registerOutput<String?>('sourceDir');
    sourceFile = registerOutput<String?>('sourceFile');
    sources = registerOutput<List<FileSource>?>(
      'sources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, FileSource.fromMap),
      ),
    );
    type = registerOutput<String>('type');
  }

  /// Gets an existing [File] resource's state with the given [name] and [id].
  static File get(
    String name,
    pulumi.Input<String> id, {
    FileState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return File._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  File._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'archive:index/file:File',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    excludeSymlinkDirectories = registerOutput<bool?>(
      'excludeSymlinkDirectories',
    );
    excludes = registerOutput<List<String>?>(
      'excludes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    outputBase64sha256 = registerOutput<String>('outputBase64sha256');
    outputBase64sha512 = registerOutput<String>('outputBase64sha512');
    outputFileMode = registerOutput<String?>('outputFileMode');
    outputMd5 = registerOutput<String>('outputMd5');
    outputPath = registerOutput<String>('outputPath');
    outputSha = registerOutput<String>('outputSha');
    outputSha256 = registerOutput<String>('outputSha256');
    outputSha512 = registerOutput<String>('outputSha512');
    outputSize = registerOutput<int>('outputSize');
    sourceContent = registerOutput<String?>('sourceContent');
    sourceContentFilename = registerOutput<String?>('sourceContentFilename');
    sourceDir = registerOutput<String?>('sourceDir');
    sourceFile = registerOutput<String?>('sourceFile');
    sources = registerOutput<List<FileSource>?>(
      'sources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, FileSource.fromMap),
      ),
    );
    type = registerOutput<String>('type');
  }

  /// Creates a typed reference to an existing [File] resource.
  File.reference(String urn)
    : super(
        'archive:index/file:File',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    excludeSymlinkDirectories = registerOutput<bool?>(
      'excludeSymlinkDirectories',
    );
    excludes = registerOutput<List<String>?>(
      'excludes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    outputBase64sha256 = registerOutput<String>('outputBase64sha256');
    outputBase64sha512 = registerOutput<String>('outputBase64sha512');
    outputFileMode = registerOutput<String?>('outputFileMode');
    outputMd5 = registerOutput<String>('outputMd5');
    outputPath = registerOutput<String>('outputPath');
    outputSha = registerOutput<String>('outputSha');
    outputSha256 = registerOutput<String>('outputSha256');
    outputSha512 = registerOutput<String>('outputSha512');
    outputSize = registerOutput<int>('outputSize');
    sourceContent = registerOutput<String?>('sourceContent');
    sourceContentFilename = registerOutput<String?>('sourceContentFilename');
    sourceDir = registerOutput<String?>('sourceDir');
    sourceFile = registerOutput<String?>('sourceFile');
    sources = registerOutput<List<FileSource>?>(
      'sources',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeObjectList(value, FileSource.fromMap),
      ),
    );
    type = registerOutput<String>('type');
  }
}
