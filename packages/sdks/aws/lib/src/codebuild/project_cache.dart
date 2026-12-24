// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectCache({
  /// Namespace that determines the scope in which a cache is shared across multiple projects.
  final pulumi.Input<String?>? cacheNamespace,

  /// Location where the AWS CodeBuild project stores cached resources. For
  /// type `S3`, the value must be a valid S3 bucket name/prefix.
  final pulumi.Input<String?>? location,

  /// Specifies settings that AWS CodeBuild uses to store and reuse build
  /// dependencies. Valid values:  `LOCAL_SOURCE_CACHE`, `LOCAL_DOCKER_LAYER_CACHE`, `LOCAL_CUSTOM_CACHE`.
  final pulumi.Input<List<String>?>? modes,

  /// Type of storage that will be used for the AWS CodeBuild project cache. Valid values: `NO_CACHE`,
  /// `LOCAL`, `S3`. Defaults to `NO_CACHE`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheNamespace': ?cacheNamespace,
      'location': ?location,
      'modes': ?modes,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheNamespace: pulumi.decodeOptionalInput(
        map['cacheNamespace'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modes: pulumi.decodeOptionalInput(
        map['modes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
