// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workers_result_previews_base_config_cache_options.dart';
import 'get_workers_result_previews_base_config_env.dart';
import 'get_workers_result_previews_base_config_limits.dart';
import 'get_workers_result_previews_base_config_observability.dart';
import 'get_workers_result_previews_base_config_placement.dart';
import 'get_workers_result_previews_base_config_tail_consumer.dart';

class const GetWorkersResultPreviewsBaseConfig({
  /// Cache options used when creating new Previews.
  required final pulumi.Input<GetWorkersResultPreviewsBaseConfigCacheOptions>
  cacheOptions,

  /// Bindings used when creating new Previews, keyed by binding name.
  required final pulumi.Input<
    Map<String, GetWorkersResultPreviewsBaseConfigEnv>
  >
  env,

  /// Resource limits enforced at runtime for newly created Previews.
  required final pulumi.Input<GetWorkersResultPreviewsBaseConfigLimits> limits,

  /// Whether logpush is enabled when creating new Previews.
  required final pulumi.Input<bool> logpush,

  /// Observability settings used when creating new Previews.
  required final pulumi.Input<GetWorkersResultPreviewsBaseConfigObservability>
  observability,

  /// Placement configuration used when creating new Previews.
  required final pulumi.Input<GetWorkersResultPreviewsBaseConfigPlacement>
  placement,

  /// Other Workers that should consume logs from newly created Previews.
  required final pulumi.Input<
    List<GetWorkersResultPreviewsBaseConfigTailConsumer>
  >
  tailConsumers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheOptions':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'env':
          pulumi.Input.mapInputValue<
            Map<String, GetWorkersResultPreviewsBaseConfigEnv>,
            Map<String, Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetWorkersResultPreviewsBaseConfigEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'logpush': logpush,
      'observability':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'placement':
          pulumi.Input.mapInputValue<
            GetWorkersResultPreviewsBaseConfigPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'tailConsumers':
          pulumi.Input.mapInputValue<
            List<GetWorkersResultPreviewsBaseConfigTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkersResultPreviewsBaseConfigTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheOptions: pulumi.decodeObjectInput(
        map['cacheOptions'],
        GetWorkersResultPreviewsBaseConfigCacheOptions.fromMap,
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetWorkersResultPreviewsBaseConfigEnv.fromMap,
        ),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GetWorkersResultPreviewsBaseConfigLimits.fromMap,
      ),
      logpush: pulumi.decodeInput(map['logpush'], pulumi.decodeBool),
      observability: pulumi.decodeObjectInput(
        map['observability'],
        GetWorkersResultPreviewsBaseConfigObservability.fromMap,
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetWorkersResultPreviewsBaseConfigPlacement.fromMap,
      ),
      tailConsumers: pulumi.decodeInput(
        map['tailConsumers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkersResultPreviewsBaseConfigTailConsumer.fromMap,
        ),
      ),
    );
  }
}
