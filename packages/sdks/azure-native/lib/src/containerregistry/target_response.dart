// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The target of the event.
class const TargetResponse({
  /// The digest of the content, as defined by the Registry V2 HTTP API Specification.
  final pulumi.Input<String?>? digest,

  /// The number of bytes of the content. Same as Size field.
  final pulumi.Input<double?>? length,

  /// The MIME type of the referenced object.
  final pulumi.Input<String?>? mediaType,

  /// The name of the artifact.
  final pulumi.Input<String?>? name,

  /// The repository name.
  final pulumi.Input<String?>? repository,

  /// The number of bytes of the content. Same as Length field.
  final pulumi.Input<double?>? size,

  /// The tag name.
  final pulumi.Input<String?>? tag,

  /// The direct URL to the content.
  final pulumi.Input<String?>? url,

  /// The version of the artifact.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digest': ?digest,
      'length': ?length,
      'mediaType': ?mediaType,
      'name': ?name,
      'repository': ?repository,
      'size': ?size,
      'tag': ?tag,
      'url': ?url,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeOptionalInput(map['digest'], pulumi.decodeString),
      length: pulumi.decodeOptionalInput(map['length'], pulumi.decodeNumber),
      mediaType: pulumi.decodeOptionalInput(
        map['mediaType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      repository: pulumi.decodeOptionalInput(
        map['repository'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeNumber),
      tag: pulumi.decodeOptionalInput(map['tag'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
