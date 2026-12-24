// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'worker_previews_base_config_cache_options.dart';
import 'worker_previews_base_config_env.dart';
import 'worker_previews_base_config_limits.dart';
import 'worker_previews_base_config_observability.dart';
import 'worker_previews_base_config_placement.dart';
import 'worker_previews_base_config_tail_consumer.dart';

class const WorkerPreviewsBaseConfig({
  /// Cache options used when creating new Previews.
  final pulumi.Input<WorkerPreviewsBaseConfigCacheOptions?>? cacheOptions,

  /// Bindings used when creating new Previews, keyed by binding name.
  final pulumi.Input<Map<String, WorkerPreviewsBaseConfigEnv>?>? env,

  /// Resource limits enforced at runtime for newly created Previews.
  final pulumi.Input<WorkerPreviewsBaseConfigLimits?>? limits,

  /// Whether logpush is enabled when creating new Previews.
  final pulumi.Input<bool?>? logpush,

  /// Observability settings used when creating new Previews.
  final pulumi.Input<WorkerPreviewsBaseConfigObservability?>? observability,

  /// Placement configuration used when creating new Previews.
  final pulumi.Input<WorkerPreviewsBaseConfigPlacement?>? placement,

  /// Other Workers that should consume logs from newly created Previews.
  final pulumi.Input<List<WorkerPreviewsBaseConfigTailConsumer>?>?
  tailConsumers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cacheOptions':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigCacheOptions,
            Map<String, dynamic>
          >(cacheOptions, (value) => value.toMap()),
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, WorkerPreviewsBaseConfigEnv>,
            Map<String, Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeMapValues<
                  WorkerPreviewsBaseConfigEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'logpush': ?logpush,
      'observability':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigObservability,
            Map<String, dynamic>
          >(observability, (value) => value.toMap()),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPreviewsBaseConfigPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'tailConsumers':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerPreviewsBaseConfigTailConsumer>,
            List<Map<String, dynamic>>
          >(
            tailConsumers,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerPreviewsBaseConfigTailConsumer,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cacheOptions: pulumi.decodeOptionalObjectInput(
        map['cacheOptions'],
        WorkerPreviewsBaseConfigCacheOptions.fromMap,
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) =>
            pulumi.decodeObjectMap(value, WorkerPreviewsBaseConfigEnv.fromMap),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        WorkerPreviewsBaseConfigLimits.fromMap,
      ),
      logpush: pulumi.decodeOptionalInput(map['logpush'], pulumi.decodeBool),
      observability: pulumi.decodeOptionalObjectInput(
        map['observability'],
        WorkerPreviewsBaseConfigObservability.fromMap,
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        WorkerPreviewsBaseConfigPlacement.fromMap,
      ),
      tailConsumers: pulumi.decodeOptionalInput(
        map['tailConsumers'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkerPreviewsBaseConfigTailConsumer.fromMap,
        ),
      ),
    );
  }
}
