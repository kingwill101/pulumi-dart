// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vertex_ai_cache_config_ai_cache_config_args_doc}
/// The set of arguments for AiCacheConfig.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_cache_config_ai_cache_config_args_doc}
class const AiCacheConfigArgs({
  /// If set to true, disables GenAI caching. Otherwise caching is enabled.
  required final pulumi.Input<bool> disableCache,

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
      'disableCache': disableCache,
      'project': ?project,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableCache: pulumi.decodeInput(map['disableCache'], pulumi.decodeBool),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
