// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_deployment_configs_preview_ai_bindings.dart';
import 'pages_project_deployment_configs_preview_analytics_engine_datasets.dart';
import 'pages_project_deployment_configs_preview_d1_databases.dart';
import 'pages_project_deployment_configs_preview_durable_object_namespaces.dart';
import 'pages_project_deployment_configs_preview_env_vars.dart';
import 'pages_project_deployment_configs_preview_hyperdrive_bindings.dart';
import 'pages_project_deployment_configs_preview_kv_namespaces.dart';
import 'pages_project_deployment_configs_preview_limits.dart';
import 'pages_project_deployment_configs_preview_mtls_certificates.dart';
import 'pages_project_deployment_configs_preview_placement.dart';
import 'pages_project_deployment_configs_preview_queue_producers.dart';
import 'pages_project_deployment_configs_preview_r2_buckets.dart';
import 'pages_project_deployment_configs_preview_services.dart';
import 'pages_project_deployment_configs_preview_vectorize_bindings.dart';

class const PagesProjectDeploymentConfigsPreview({
  /// Constellation bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewAiBindings>?
  >?
  aiBindings,

  /// Whether to always use the latest compatibility date for Pages Functions.
  final pulumi.Input<bool?>? alwaysUseLatestCompatibilityDate,

  /// Analytics Engine bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets>?
  >?
  analyticsEngineDatasets,

  /// Browser bindings used for Pages Functions.
  final pulumi.Input<Map<String, Map<String, dynamic>>?>? browsers,

  /// The major version of the build image to use for Pages Functions. Version 1 is retired and its projects are moved to version 3. Once a project's builds have been moved, a request that sets version 1 is rejected.
  final pulumi.Input<int?>? buildImageMajorVersion,

  /// Compatibility date used for Pages Functions.
  final pulumi.Input<String?>? compatibilityDate,

  /// Compatibility flags used for Pages Functions.
  final pulumi.Input<List<String>?>? compatibilityFlags,

  /// D1 databases used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewD1Databases>?
  >?
  d1Databases,

  /// Durable Object namespaces used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewDurableObjectNamespaces>?
  >?
  durableObjectNamespaces,

  /// Environment variables used for builds and Pages Functions.
  final pulumi.Input<Map<String, PagesProjectDeploymentConfigsPreviewEnvVars>?>?
  envVars,

  /// Whether to fail open when the deployment config cannot be applied.
  final pulumi.Input<bool?>? failOpen,

  /// Hyperdrive bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewHyperdriveBindings>?
  >?
  hyperdriveBindings,

  /// KV namespaces used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewKvNamespaces>?
  >?
  kvNamespaces,

  /// Limits for Pages Functions.
  final pulumi.Input<PagesProjectDeploymentConfigsPreviewLimits?>? limits,

  /// mTLS bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewMtlsCertificates>?
  >?
  mtlsCertificates,

  /// Placement setting used for Pages Functions.
  final pulumi.Input<PagesProjectDeploymentConfigsPreviewPlacement?>? placement,

  /// Queue Producer bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewQueueProducers>?
  >?
  queueProducers,

  /// R2 buckets used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewR2Buckets>?
  >?
  r2Buckets,

  /// Services used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewServices>?
  >?
  services,

  /// The usage model for Pages Functions.
  /// Available values: "standard", "bundled", "unbound".
  final pulumi.Input<String?>? usageModel,

  /// Vectorize bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsPreviewVectorizeBindings>?
  >?
  vectorizeBindings,

  /// Hash of the Wrangler configuration used for the deployment.
  final pulumi.Input<String?>? wranglerConfigHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiBindings':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewAiBindings>,
            Map<String, Map<String, dynamic>>
          >(
            aiBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewAiBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alwaysUseLatestCompatibilityDate': ?alwaysUseLatestCompatibilityDate,
      'analyticsEngineDatasets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets
            >,
            Map<String, Map<String, dynamic>>
          >(
            analyticsEngineDatasets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browsers': ?browsers,
      'buildImageMajorVersion': ?buildImageMajorVersion,
      'compatibilityDate': ?compatibilityDate,
      'compatibilityFlags': ?compatibilityFlags,
      'd1Databases':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewD1Databases>,
            Map<String, Map<String, dynamic>>
          >(
            d1Databases,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewD1Databases,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjectNamespaces':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsPreviewDurableObjectNamespaces
            >,
            Map<String, Map<String, dynamic>>
          >(
            durableObjectNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewDurableObjectNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envVars':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failOpen': ?failOpen,
      'hyperdriveBindings':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewHyperdriveBindings>,
            Map<String, Map<String, dynamic>>
          >(
            hyperdriveBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewHyperdriveBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kvNamespaces':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewKvNamespaces>,
            Map<String, Map<String, dynamic>>
          >(
            kvNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewKvNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigsPreviewLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mtlsCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewMtlsCertificates>,
            Map<String, Map<String, dynamic>>
          >(
            mtlsCertificates,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewMtlsCertificates,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigsPreviewPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'queueProducers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewQueueProducers>,
            Map<String, Map<String, dynamic>>
          >(
            queueProducers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewQueueProducers,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'r2Buckets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewR2Buckets>,
            Map<String, Map<String, dynamic>>
          >(
            r2Buckets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewR2Buckets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewServices>,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewServices,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': ?usageModel,
      'vectorizeBindings':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsPreviewVectorizeBindings>,
            Map<String, Map<String, dynamic>>
          >(
            vectorizeBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsPreviewVectorizeBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wranglerConfigHash': ?wranglerConfigHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiBindings: pulumi.decodeOptionalInput(
        map['aiBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewAiBindings.fromMap,
        ),
      ),
      alwaysUseLatestCompatibilityDate: pulumi.decodeOptionalInput(
        map['alwaysUseLatestCompatibilityDate'],
        pulumi.decodeBool,
      ),
      analyticsEngineDatasets: pulumi.decodeOptionalInput(
        map['analyticsEngineDatasets'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets.fromMap,
        ),
      ),
      browsers: pulumi.decodeOptionalInput(
        map['browsers'],
        (value) => pulumi.decodeMap(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      buildImageMajorVersion: pulumi.decodeOptionalInput(
        map['buildImageMajorVersion'],
        pulumi.decodeInt,
      ),
      compatibilityDate: pulumi.decodeOptionalInput(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeOptionalInput(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      d1Databases: pulumi.decodeOptionalInput(
        map['d1Databases'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewD1Databases.fromMap,
        ),
      ),
      durableObjectNamespaces: pulumi.decodeOptionalInput(
        map['durableObjectNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewDurableObjectNamespaces.fromMap,
        ),
      ),
      envVars: pulumi.decodeOptionalInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewEnvVars.fromMap,
        ),
      ),
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
      hyperdriveBindings: pulumi.decodeOptionalInput(
        map['hyperdriveBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewHyperdriveBindings.fromMap,
        ),
      ),
      kvNamespaces: pulumi.decodeOptionalInput(
        map['kvNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewKvNamespaces.fromMap,
        ),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        PagesProjectDeploymentConfigsPreviewLimits.fromMap,
      ),
      mtlsCertificates: pulumi.decodeOptionalInput(
        map['mtlsCertificates'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewMtlsCertificates.fromMap,
        ),
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        PagesProjectDeploymentConfigsPreviewPlacement.fromMap,
      ),
      queueProducers: pulumi.decodeOptionalInput(
        map['queueProducers'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewQueueProducers.fromMap,
        ),
      ),
      r2Buckets: pulumi.decodeOptionalInput(
        map['r2Buckets'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewR2Buckets.fromMap,
        ),
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewServices.fromMap,
        ),
      ),
      usageModel: pulumi.decodeOptionalInput(
        map['usageModel'],
        pulumi.decodeString,
      ),
      vectorizeBindings: pulumi.decodeOptionalInput(
        map['vectorizeBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsPreviewVectorizeBindings.fromMap,
        ),
      ),
      wranglerConfigHash: pulumi.decodeOptionalInput(
        map['wranglerConfigHash'],
        pulumi.decodeString,
      ),
    );
  }
}
