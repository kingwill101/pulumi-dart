// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ShareFile resources.
class const ShareFileState({
  /// Sets the file’s Content-Disposition header.
  final pulumi.Input<String?>? contentDisposition,

  /// Specifies which content encodings have been applied to the file.
  final pulumi.Input<String?>? contentEncoding,

  /// The length in bytes of the file content
  final pulumi.Input<int?>? contentLength,

  /// The MD5 sum of the file contents. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** This property is intended to be used with the Terraform internal filemd5 and md5 functions when `source` is defined.
  final pulumi.Input<String?>? contentMd5,

  /// The content type of the share file. Defaults to `application/octet-stream`.
  final pulumi.Input<String?>? contentType,

  /// A mapping of metadata to assign to this file.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name (or path) of the File that should be created within this File Share. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The storage share directory that you would like the file placed into. Changing this forces a new resource to be created. Defaults to `""`.
  final pulumi.Input<String?>? path,

  /// An absolute path to a file on the local system. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The file specified with `source` can not be empty.
  final pulumi.Input<String?>? source,
  final pulumi.Input<String?>? storageShareId,

  /// The Storage Share URL in which this file will be placed into. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageShareUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentDisposition': ?contentDisposition,
      'contentEncoding': ?contentEncoding,
      'contentLength': ?contentLength,
      'contentMd5': ?contentMd5,
      'contentType': ?contentType,
      'metadata': ?metadata,
      'name': ?name,
      'path': ?path,
      'source': ?source,
      'storageShareId': ?storageShareId,
      'storageShareUrl': ?storageShareUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentDisposition: pulumi.decodeOptionalInput(
        map['contentDisposition'],
        pulumi.decodeString,
      ),
      contentEncoding: pulumi.decodeOptionalInput(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
      contentLength: pulumi.decodeOptionalInput(
        map['contentLength'],
        pulumi.decodeInt,
      ),
      contentMd5: pulumi.decodeOptionalInput(
        map['contentMd5'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      storageShareId: pulumi.decodeOptionalInput(
        map['storageShareId'],
        pulumi.decodeString,
      ),
      storageShareUrl: pulumi.decodeOptionalInput(
        map['storageShareUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
