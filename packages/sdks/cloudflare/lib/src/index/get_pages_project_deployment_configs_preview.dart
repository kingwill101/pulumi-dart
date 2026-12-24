// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_project_deployment_configs_preview_ai_bindings.dart';
import 'get_pages_project_deployment_configs_preview_analytics_engine_datasets.dart';
import 'get_pages_project_deployment_configs_preview_d1_databases.dart';
import 'get_pages_project_deployment_configs_preview_durable_object_namespaces.dart';
import 'get_pages_project_deployment_configs_preview_env_vars.dart';
import 'get_pages_project_deployment_configs_preview_hyperdrive_bindings.dart';
import 'get_pages_project_deployment_configs_preview_kv_namespaces.dart';
import 'get_pages_project_deployment_configs_preview_limits.dart';
import 'get_pages_project_deployment_configs_preview_mtls_certificates.dart';
import 'get_pages_project_deployment_configs_preview_placement.dart';
import 'get_pages_project_deployment_configs_preview_queue_producers.dart';
import 'get_pages_project_deployment_configs_preview_r2_buckets.dart';
import 'get_pages_project_deployment_configs_preview_services.dart';
import 'get_pages_project_deployment_configs_preview_vectorize_bindings.dart';

class const GetPagesProjectDeploymentConfigsPreview({
  /// Constellation bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewAiBindings>
  >
  aiBindings,

  /// Whether to always use the latest compatibility date for Pages Functions.
  required final pulumi.Input<bool> alwaysUseLatestCompatibilityDate,

  /// Analytics Engine bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets>
  >
  analyticsEngineDatasets,

  /// Browser bindings used for Pages Functions.
  required final pulumi.Input<Map<String, Map<String, dynamic>>> browsers,

  /// The major version of the build image to use for Pages Functions. Version 1 is retired and its projects are moved to version 3. Once a project's builds have been moved, this is the version the builds run on and `buildImageAutoUpgrade` is set on the project.
  required final pulumi.Input<int> buildImageMajorVersion,

  /// Compatibility date used for Pages Functions.
  required final pulumi.Input<String> compatibilityDate,

  /// Compatibility flags used for Pages Functions.
  required final pulumi.Input<List<String>> compatibilityFlags,

  /// D1 databases used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewD1Databases>
  >
  d1Databases,

  /// Durable Object namespaces used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewDurableObjectNamespaces>
  >
  durableObjectNamespaces,

  /// Environment variables used for builds and Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewEnvVars>
  >
  envVars,

  /// Whether to fail open when the deployment config cannot be applied.
  required final pulumi.Input<bool> failOpen,

  /// Hyperdrive bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewHyperdriveBindings>
  >
  hyperdriveBindings,

  /// KV namespaces used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewKvNamespaces>
  >
  kvNamespaces,

  /// Limits for Pages Functions.
  required final pulumi.Input<GetPagesProjectDeploymentConfigsPreviewLimits>
  limits,

  /// mTLS bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewMtlsCertificates>
  >
  mtlsCertificates,

  /// Placement setting used for Pages Functions.
  required final pulumi.Input<GetPagesProjectDeploymentConfigsPreviewPlacement>
  placement,

  /// Queue Producer bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewQueueProducers>
  >
  queueProducers,

  /// R2 buckets used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewR2Buckets>
  >
  r2Buckets,

  /// Services used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewServices>
  >
  services,

  /// The usage model for Pages Functions.
  /// Available values: "standard", "bundled", "unbound".
  required final pulumi.Input<String> usageModel,

  /// Vectorize bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsPreviewVectorizeBindings>
  >
  vectorizeBindings,

  /// Hash of the Wrangler configuration used for the deployment.
  required final pulumi.Input<String> wranglerConfigHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiBindings':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewAiBindings>,
            Map<String, Map<String, dynamic>>
          >(
            aiBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewAiBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alwaysUseLatestCompatibilityDate': alwaysUseLatestCompatibilityDate,
      'analyticsEngineDatasets':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets
            >,
            Map<String, Map<String, dynamic>>
          >(
            analyticsEngineDatasets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browsers': browsers,
      'buildImageMajorVersion': buildImageMajorVersion,
      'compatibilityDate': compatibilityDate,
      'compatibilityFlags': compatibilityFlags,
      'd1Databases':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewD1Databases>,
            Map<String, Map<String, dynamic>>
          >(
            d1Databases,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewD1Databases,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjectNamespaces':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsPreviewDurableObjectNamespaces
            >,
            Map<String, Map<String, dynamic>>
          >(
            durableObjectNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewDurableObjectNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envVars':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failOpen': failOpen,
      'hyperdriveBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsPreviewHyperdriveBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            hyperdriveBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewHyperdriveBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kvNamespaces':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewKvNamespaces>,
            Map<String, Map<String, dynamic>>
          >(
            kvNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewKvNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          pulumi.Input.mapInputValue<
            GetPagesProjectDeploymentConfigsPreviewLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mtlsCertificates':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsPreviewMtlsCertificates
            >,
            Map<String, Map<String, dynamic>>
          >(
            mtlsCertificates,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewMtlsCertificates,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          pulumi.Input.mapInputValue<
            GetPagesProjectDeploymentConfigsPreviewPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'queueProducers':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewQueueProducers>,
            Map<String, Map<String, dynamic>>
          >(
            queueProducers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewQueueProducers,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'r2Buckets':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewR2Buckets>,
            Map<String, Map<String, dynamic>>
          >(
            r2Buckets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewR2Buckets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'services':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsPreviewServices>,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewServices,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': usageModel,
      'vectorizeBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsPreviewVectorizeBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            vectorizeBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsPreviewVectorizeBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'wranglerConfigHash': wranglerConfigHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiBindings: pulumi.decodeInput(
        map['aiBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewAiBindings.fromMap,
        ),
      ),
      alwaysUseLatestCompatibilityDate: pulumi.decodeInput(
        map['alwaysUseLatestCompatibilityDate'],
        pulumi.decodeBool,
      ),
      analyticsEngineDatasets: pulumi.decodeInput(
        map['analyticsEngineDatasets'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewAnalyticsEngineDatasets
              .fromMap,
        ),
      ),
      browsers: pulumi.decodeInput(
        map['browsers'],
        (value) => pulumi.decodeMap(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      buildImageMajorVersion: pulumi.decodeInput(
        map['buildImageMajorVersion'],
        pulumi.decodeInt,
      ),
      compatibilityDate: pulumi.decodeInput(
        map['compatibilityDate'],
        pulumi.decodeString,
      ),
      compatibilityFlags: pulumi.decodeInput(
        map['compatibilityFlags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      d1Databases: pulumi.decodeInput(
        map['d1Databases'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewD1Databases.fromMap,
        ),
      ),
      durableObjectNamespaces: pulumi.decodeInput(
        map['durableObjectNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewDurableObjectNamespaces
              .fromMap,
        ),
      ),
      envVars: pulumi.decodeInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewEnvVars.fromMap,
        ),
      ),
      failOpen: pulumi.decodeInput(map['failOpen'], pulumi.decodeBool),
      hyperdriveBindings: pulumi.decodeInput(
        map['hyperdriveBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewHyperdriveBindings.fromMap,
        ),
      ),
      kvNamespaces: pulumi.decodeInput(
        map['kvNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewKvNamespaces.fromMap,
        ),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GetPagesProjectDeploymentConfigsPreviewLimits.fromMap,
      ),
      mtlsCertificates: pulumi.decodeInput(
        map['mtlsCertificates'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewMtlsCertificates.fromMap,
        ),
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetPagesProjectDeploymentConfigsPreviewPlacement.fromMap,
      ),
      queueProducers: pulumi.decodeInput(
        map['queueProducers'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewQueueProducers.fromMap,
        ),
      ),
      r2Buckets: pulumi.decodeInput(
        map['r2Buckets'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewR2Buckets.fromMap,
        ),
      ),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewServices.fromMap,
        ),
      ),
      usageModel: pulumi.decodeInput(map['usageModel'], pulumi.decodeString),
      vectorizeBindings: pulumi.decodeInput(
        map['vectorizeBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsPreviewVectorizeBindings.fromMap,
        ),
      ),
      wranglerConfigHash: pulumi.decodeInput(
        map['wranglerConfigHash'],
        pulumi.decodeString,
      ),
    );
  }
}
