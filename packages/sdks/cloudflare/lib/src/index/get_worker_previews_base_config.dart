// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_previews_base_config_cache_options.dart';
import 'get_worker_previews_base_config_env.dart';
import 'get_worker_previews_base_config_limits.dart';
import 'get_worker_previews_base_config_observability.dart';
import 'get_worker_previews_base_config_placement.dart';
import 'get_worker_previews_base_config_tail_consumer.dart';

class const GetWorkerPreviewsBaseConfig({
  /// Cache options used when creating new Previews.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigCacheOptions>
  cacheOptions,

  /// Bindings used when creating new Previews, keyed by binding name.
  required final pulumi.Input<Map<String, GetWorkerPreviewsBaseConfigEnv>> env,

  /// Resource limits enforced at runtime for newly created Previews.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigLimits> limits,

  /// Whether logpush is enabled when creating new Previews.
  required final pulumi.Input<bool> logpush,

  /// Observability settings used when creating new Previews.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigObservability>
  observability,

  /// Placement configuration used when creating new Previews.
  required final pulumi.Input<GetWorkerPreviewsBaseConfigPlacement> placement,

  /// Other Workers that should consume logs from newly created Previews.
  required final pulumi.Input<List<GetWorkerPreviewsBaseConfigTailConsumer>>
  tailConsumers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheOptions':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'env':
          pulumi.Input.mapInputValue<
            Map<String, GetWorkerPreviewsBaseConfigEnv>,
            Map<String, Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetWorkerPreviewsBaseConfigEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'logpush': logpush,
      'observability':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'placement':
          pulumi.Input.mapInputValue<
            GetWorkerPreviewsBaseConfigPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'tailConsumers':
          pulumi.Input.mapInputValue<
            List<GetWorkerPreviewsBaseConfigTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPreviewsBaseConfigTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheOptions: pulumi.decodeObjectInput(
        map['cacheOptions'],
        GetWorkerPreviewsBaseConfigCacheOptions.fromMap,
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetWorkerPreviewsBaseConfigEnv.fromMap,
        ),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GetWorkerPreviewsBaseConfigLimits.fromMap,
      ),
      logpush: pulumi.decodeInput(map['logpush'], pulumi.decodeBool),
      observability: pulumi.decodeObjectInput(
        map['observability'],
        GetWorkerPreviewsBaseConfigObservability.fromMap,
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetWorkerPreviewsBaseConfigPlacement.fromMap,
      ),
      tailConsumers: pulumi.decodeInput(
        map['tailConsumers'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPreviewsBaseConfigTailConsumer.fromMap,
        ),
      ),
    );
  }
}
