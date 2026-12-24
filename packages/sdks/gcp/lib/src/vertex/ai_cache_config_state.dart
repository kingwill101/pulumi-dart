// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AiCacheConfig resources.
class const AiCacheConfigState({
  /// If set to true, disables GenAI caching. Otherwise caching is enabled.
  final pulumi.Input<bool?>? disableCache,

  /// Identifier. name of the cache config. Format: - `projects/{project}/cacheConfig`.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of the Vertex AI API endpoint used to manage the cache config, e.g. `us-central1`.
  /// The cache config is a project-level setting, so this only selects which regional endpoint
  /// requests are sent to. If not specified, the provider-level region is used.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableCache': ?disableCache,
      'name': ?name,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableCache: pulumi.decodeOptionalInput(
        map['disableCache'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
