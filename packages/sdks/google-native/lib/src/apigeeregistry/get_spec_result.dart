// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSpec.
class const GetSpecResult({
  /// Annotations attach non-identifying metadata to resources. Annotation keys and values are less restricted than those of labels, but should be generally used for small values of broad interest. Larger, topic- specific metadata should be stored in Artifacts.
  final Map<String, String>? annotations,

  /// Input only. The contents of the spec. Provided by API callers when specs are created or updated. To access the contents of a spec, use GetApiSpecContents.
  final String? contents,

  /// Creation timestamp; when the spec resource was created.
  final String? createTime,

  /// A detailed description.
  final String? description,

  /// A possibly-hierarchical name used to refer to the spec from other specs.
  final String? filename,

  /// A SHA-256 hash of the spec's contents. If the spec is gzipped, this is the hash of the uncompressed spec.
  final String? hash,

  /// Labels attach identifying metadata to resources. Identifying metadata can be used to filter list operations. Label keys and values can be no longer than 64 characters (Unicode codepoints), can only contain lowercase letters, numeric characters, underscores and dashes. International characters are allowed. No more than 64 user labels can be associated with one resource (System labels are excluded). See https://goo.gl/xmQnxf for more information and examples of labels. System reserved label keys are prefixed with `apigeeregistry.googleapis.com/` and cannot be changed.
  final Map<String, String>? labels,

  /// A style (format) descriptor for this spec that is specified as a [Media Type](https://en.wikipedia.org/wiki/Media_type). Possible values include `application/vnd.apigee.proto`, `application/vnd.apigee.openapi`, and `application/vnd.apigee.graphql`, with possible suffixes representing compression types. These hypothetical names are defined in the vendor tree defined in RFC6838 (https://tools.ietf.org/html/rfc6838) and are not final. Content types can specify compression. Currently only GZip compression is supported (indicated with "+gzip").
  final String? mimeType,

  /// Resource name.
  final String? name,

  /// Revision creation timestamp; when the represented revision was created.
  final String? revisionCreateTime,

  /// Immutable. The revision ID of the spec. A new revision is committed whenever the spec contents are changed. The format is an 8-character hexadecimal string.
  final String? revisionId,

  /// Last update timestamp: when the represented revision was last modified.
  final String? revisionUpdateTime,

  /// The size of the spec file in bytes. If the spec is gzipped, this is the size of the uncompressed spec.
  final int? sizeBytes,

  /// The original source URI of the spec (if one exists). This is an external location that can be used for reference purposes but which may not be authoritative since this external resource may change after the spec is retrieved.
  final String? sourceUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'contents': ?contents,
      'createTime': ?createTime,
      'description': ?description,
      'filename': ?filename,
      'hash': ?hash,
      'labels': ?labels,
      'mimeType': ?mimeType,
      'name': ?name,
      'revisionCreateTime': ?revisionCreateTime,
      'revisionId': ?revisionId,
      'revisionUpdateTime': ?revisionUpdateTime,
      'sizeBytes': ?sizeBytes,
      'sourceUri': ?sourceUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      contents: pulumi.decodeOptional(map['contents'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      filename: pulumi.decodeOptional(map['filename'], pulumi.decodeString),
      hash: pulumi.decodeOptional(map['hash'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mimeType: pulumi.decodeOptional(map['mimeType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      revisionCreateTime: pulumi.decodeOptional(
        map['revisionCreateTime'],
        pulumi.decodeString,
      ),
      revisionId: pulumi.decodeOptional(map['revisionId'], pulumi.decodeString),
      revisionUpdateTime: pulumi.decodeOptional(
        map['revisionUpdateTime'],
        pulumi.decodeString,
      ),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeInt),
      sourceUri: pulumi.decodeOptional(map['sourceUri'], pulumi.decodeString),
    );
  }
}
