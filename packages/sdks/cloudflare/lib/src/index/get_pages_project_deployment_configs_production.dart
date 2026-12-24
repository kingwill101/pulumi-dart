// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_project_deployment_configs_production_ai_bindings.dart';
import 'get_pages_project_deployment_configs_production_analytics_engine_datasets.dart';
import 'get_pages_project_deployment_configs_production_d1_databases.dart';
import 'get_pages_project_deployment_configs_production_durable_object_namespaces.dart';
import 'get_pages_project_deployment_configs_production_env_vars.dart';
import 'get_pages_project_deployment_configs_production_hyperdrive_bindings.dart';
import 'get_pages_project_deployment_configs_production_kv_namespaces.dart';
import 'get_pages_project_deployment_configs_production_limits.dart';
import 'get_pages_project_deployment_configs_production_mtls_certificates.dart';
import 'get_pages_project_deployment_configs_production_placement.dart';
import 'get_pages_project_deployment_configs_production_queue_producers.dart';
import 'get_pages_project_deployment_configs_production_r2_buckets.dart';
import 'get_pages_project_deployment_configs_production_services.dart';
import 'get_pages_project_deployment_configs_production_vectorize_bindings.dart';

class const GetPagesProjectDeploymentConfigsProduction({
  /// Constellation bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionAiBindings>
  >
  aiBindings,

  /// Whether to always use the latest compatibility date for Pages Functions.
  required final pulumi.Input<bool> alwaysUseLatestCompatibilityDate,

  /// Analytics Engine bindings used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets
    >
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
    Map<String, GetPagesProjectDeploymentConfigsProductionD1Databases>
  >
  d1Databases,

  /// Durable Object namespaces used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectDeploymentConfigsProductionDurableObjectNamespaces
    >
  >
  durableObjectNamespaces,

  /// Environment variables used for builds and Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionEnvVars>
  >
  envVars,

  /// Whether to fail open when the deployment config cannot be applied.
  required final pulumi.Input<bool> failOpen,

  /// Hyperdrive bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionHyperdriveBindings>
  >
  hyperdriveBindings,

  /// KV namespaces used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionKvNamespaces>
  >
  kvNamespaces,

  /// Limits for Pages Functions.
  required final pulumi.Input<GetPagesProjectDeploymentConfigsProductionLimits>
  limits,

  /// mTLS bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionMtlsCertificates>
  >
  mtlsCertificates,

  /// Placement setting used for Pages Functions.
  required final pulumi.Input<
    GetPagesProjectDeploymentConfigsProductionPlacement
  >
  placement,

  /// Queue Producer bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionQueueProducers>
  >
  queueProducers,

  /// R2 buckets used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionR2Buckets>
  >
  r2Buckets,

  /// Services used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionServices>
  >
  services,

  /// The usage model for Pages Functions.
  /// Available values: "standard", "bundled", "unbound".
  required final pulumi.Input<String> usageModel,

  /// Vectorize bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectDeploymentConfigsProductionVectorizeBindings>
  >
  vectorizeBindings,

  /// Hash of the Wrangler configuration used for the deployment.
  required final pulumi.Input<String> wranglerConfigHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiBindings':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsProductionAiBindings>,
            Map<String, Map<String, dynamic>>
          >(
            aiBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionAiBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alwaysUseLatestCompatibilityDate': alwaysUseLatestCompatibilityDate,
      'analyticsEngineDatasets':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets
            >,
            Map<String, Map<String, dynamic>>
          >(
            analyticsEngineDatasets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browsers': browsers,
      'buildImageMajorVersion': buildImageMajorVersion,
      'compatibilityDate': compatibilityDate,
      'compatibilityFlags': compatibilityFlags,
      'd1Databases':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsProductionD1Databases>,
            Map<String, Map<String, dynamic>>
          >(
            d1Databases,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionD1Databases,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjectNamespaces':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsProductionDurableObjectNamespaces
            >,
            Map<String, Map<String, dynamic>>
          >(
            durableObjectNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionDurableObjectNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envVars':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsProductionEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failOpen': failOpen,
      'hyperdriveBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsProductionHyperdriveBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            hyperdriveBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionHyperdriveBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kvNamespaces':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsProductionKvNamespaces>,
            Map<String, Map<String, dynamic>>
          >(
            kvNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionKvNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          pulumi.Input.mapInputValue<
            GetPagesProjectDeploymentConfigsProductionLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mtlsCertificates':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsProductionMtlsCertificates
            >,
            Map<String, Map<String, dynamic>>
          >(
            mtlsCertificates,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionMtlsCertificates,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          pulumi.Input.mapInputValue<
            GetPagesProjectDeploymentConfigsProductionPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'queueProducers':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsProductionQueueProducers
            >,
            Map<String, Map<String, dynamic>>
          >(
            queueProducers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionQueueProducers,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'r2Buckets':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsProductionR2Buckets>,
            Map<String, Map<String, dynamic>>
          >(
            r2Buckets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionR2Buckets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'services':
          pulumi.Input.mapInputValue<
            Map<String, GetPagesProjectDeploymentConfigsProductionServices>,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionServices,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': usageModel,
      'vectorizeBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectDeploymentConfigsProductionVectorizeBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            vectorizeBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectDeploymentConfigsProductionVectorizeBindings,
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
          GetPagesProjectDeploymentConfigsProductionAiBindings.fromMap,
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
          GetPagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets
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
          GetPagesProjectDeploymentConfigsProductionD1Databases.fromMap,
        ),
      ),
      durableObjectNamespaces: pulumi.decodeInput(
        map['durableObjectNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionDurableObjectNamespaces
              .fromMap,
        ),
      ),
      envVars: pulumi.decodeInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionEnvVars.fromMap,
        ),
      ),
      failOpen: pulumi.decodeInput(map['failOpen'], pulumi.decodeBool),
      hyperdriveBindings: pulumi.decodeInput(
        map['hyperdriveBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionHyperdriveBindings.fromMap,
        ),
      ),
      kvNamespaces: pulumi.decodeInput(
        map['kvNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionKvNamespaces.fromMap,
        ),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GetPagesProjectDeploymentConfigsProductionLimits.fromMap,
      ),
      mtlsCertificates: pulumi.decodeInput(
        map['mtlsCertificates'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionMtlsCertificates.fromMap,
        ),
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetPagesProjectDeploymentConfigsProductionPlacement.fromMap,
      ),
      queueProducers: pulumi.decodeInput(
        map['queueProducers'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionQueueProducers.fromMap,
        ),
      ),
      r2Buckets: pulumi.decodeInput(
        map['r2Buckets'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionR2Buckets.fromMap,
        ),
      ),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionServices.fromMap,
        ),
      ),
      usageModel: pulumi.decodeInput(map['usageModel'], pulumi.decodeString),
      vectorizeBindings: pulumi.decodeInput(
        map['vectorizeBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectDeploymentConfigsProductionVectorizeBindings.fromMap,
        ),
      ),
      wranglerConfigHash: pulumi.decodeInput(
        map['wranglerConfigHash'],
        pulumi.decodeString,
      ),
    );
  }
}
