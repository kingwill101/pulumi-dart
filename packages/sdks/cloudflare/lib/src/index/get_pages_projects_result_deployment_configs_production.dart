// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_pages_projects_result_deployment_configs_production_ai_bindings.dart';
import 'get_pages_projects_result_deployment_configs_production_analytics_engine_datasets.dart';
import 'get_pages_projects_result_deployment_configs_production_d1_databases.dart';
import 'get_pages_projects_result_deployment_configs_production_durable_object_namespaces.dart';
import 'get_pages_projects_result_deployment_configs_production_env_vars.dart';
import 'get_pages_projects_result_deployment_configs_production_hyperdrive_bindings.dart';
import 'get_pages_projects_result_deployment_configs_production_kv_namespaces.dart';
import 'get_pages_projects_result_deployment_configs_production_limits.dart';
import 'get_pages_projects_result_deployment_configs_production_mtls_certificates.dart';
import 'get_pages_projects_result_deployment_configs_production_placement.dart';
import 'get_pages_projects_result_deployment_configs_production_queue_producers.dart';
import 'get_pages_projects_result_deployment_configs_production_r2_buckets.dart';
import 'get_pages_projects_result_deployment_configs_production_services.dart';
import 'get_pages_projects_result_deployment_configs_production_vectorize_bindings.dart';

class const GetPagesProjectsResultDeploymentConfigsProduction({
  /// Constellation bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionAiBindings>
  >
  aiBindings,

  /// Whether to always use the latest compatibility date for Pages Functions.
  required final pulumi.Input<bool> alwaysUseLatestCompatibilityDate,

  /// Analytics Engine bindings used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectsResultDeploymentConfigsProductionAnalyticsEngineDatasets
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
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionD1Databases>
  >
  d1Databases,

  /// Durable Object namespaces used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectsResultDeploymentConfigsProductionDurableObjectNamespaces
    >
  >
  durableObjectNamespaces,

  /// Environment variables used for builds and Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionEnvVars>
  >
  envVars,

  /// Whether to fail open when the deployment config cannot be applied.
  required final pulumi.Input<bool> failOpen,

  /// Hyperdrive bindings used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectsResultDeploymentConfigsProductionHyperdriveBindings
    >
  >
  hyperdriveBindings,

  /// KV namespaces used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionKvNamespaces>
  >
  kvNamespaces,

  /// Limits for Pages Functions.
  required final pulumi.Input<
    GetPagesProjectsResultDeploymentConfigsProductionLimits
  >
  limits,

  /// mTLS bindings used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectsResultDeploymentConfigsProductionMtlsCertificates
    >
  >
  mtlsCertificates,

  /// Placement setting used for Pages Functions.
  required final pulumi.Input<
    GetPagesProjectsResultDeploymentConfigsProductionPlacement
  >
  placement,

  /// Queue Producer bindings used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionQueueProducers>
  >
  queueProducers,

  /// R2 buckets used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionR2Buckets>
  >
  r2Buckets,

  /// Services used for Pages Functions.
  required final pulumi.Input<
    Map<String, GetPagesProjectsResultDeploymentConfigsProductionServices>
  >
  services,

  /// The usage model for Pages Functions.
  /// Available values: "standard", "bundled", "unbound".
  required final pulumi.Input<String> usageModel,

  /// Vectorize bindings used for Pages Functions.
  required final pulumi.Input<
    Map<
      String,
      GetPagesProjectsResultDeploymentConfigsProductionVectorizeBindings
    >
  >
  vectorizeBindings,

  /// Hash of the Wrangler configuration used for the deployment.
  required final pulumi.Input<String> wranglerConfigHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionAiBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            aiBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionAiBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alwaysUseLatestCompatibilityDate': alwaysUseLatestCompatibilityDate,
      'analyticsEngineDatasets':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionAnalyticsEngineDatasets
            >,
            Map<String, Map<String, dynamic>>
          >(
            analyticsEngineDatasets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionAnalyticsEngineDatasets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browsers': browsers,
      'buildImageMajorVersion': buildImageMajorVersion,
      'compatibilityDate': compatibilityDate,
      'compatibilityFlags': compatibilityFlags,
      'd1Databases':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionD1Databases
            >,
            Map<String, Map<String, dynamic>>
          >(
            d1Databases,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionD1Databases,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjectNamespaces':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionDurableObjectNamespaces
            >,
            Map<String, Map<String, dynamic>>
          >(
            durableObjectNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionDurableObjectNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envVars':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionEnvVars
            >,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failOpen': failOpen,
      'hyperdriveBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionHyperdriveBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            hyperdriveBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionHyperdriveBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kvNamespaces':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionKvNamespaces
            >,
            Map<String, Map<String, dynamic>>
          >(
            kvNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionKvNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultDeploymentConfigsProductionLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mtlsCertificates':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionMtlsCertificates
            >,
            Map<String, Map<String, dynamic>>
          >(
            mtlsCertificates,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionMtlsCertificates,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          pulumi.Input.mapInputValue<
            GetPagesProjectsResultDeploymentConfigsProductionPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'queueProducers':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionQueueProducers
            >,
            Map<String, Map<String, dynamic>>
          >(
            queueProducers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionQueueProducers,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'r2Buckets':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionR2Buckets
            >,
            Map<String, Map<String, dynamic>>
          >(
            r2Buckets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionR2Buckets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'services':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionServices
            >,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionServices,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': usageModel,
      'vectorizeBindings':
          pulumi.Input.mapInputValue<
            Map<
              String,
              GetPagesProjectsResultDeploymentConfigsProductionVectorizeBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            vectorizeBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GetPagesProjectsResultDeploymentConfigsProductionVectorizeBindings,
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
          GetPagesProjectsResultDeploymentConfigsProductionAiBindings.fromMap,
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
          GetPagesProjectsResultDeploymentConfigsProductionAnalyticsEngineDatasets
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
          GetPagesProjectsResultDeploymentConfigsProductionD1Databases.fromMap,
        ),
      ),
      durableObjectNamespaces: pulumi.decodeInput(
        map['durableObjectNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionDurableObjectNamespaces
              .fromMap,
        ),
      ),
      envVars: pulumi.decodeInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionEnvVars.fromMap,
        ),
      ),
      failOpen: pulumi.decodeInput(map['failOpen'], pulumi.decodeBool),
      hyperdriveBindings: pulumi.decodeInput(
        map['hyperdriveBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionHyperdriveBindings
              .fromMap,
        ),
      ),
      kvNamespaces: pulumi.decodeInput(
        map['kvNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionKvNamespaces.fromMap,
        ),
      ),
      limits: pulumi.decodeObjectInput(
        map['limits'],
        GetPagesProjectsResultDeploymentConfigsProductionLimits.fromMap,
      ),
      mtlsCertificates: pulumi.decodeInput(
        map['mtlsCertificates'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionMtlsCertificates
              .fromMap,
        ),
      ),
      placement: pulumi.decodeObjectInput(
        map['placement'],
        GetPagesProjectsResultDeploymentConfigsProductionPlacement.fromMap,
      ),
      queueProducers: pulumi.decodeInput(
        map['queueProducers'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionQueueProducers
              .fromMap,
        ),
      ),
      r2Buckets: pulumi.decodeInput(
        map['r2Buckets'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionR2Buckets.fromMap,
        ),
      ),
      services: pulumi.decodeInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionServices.fromMap,
        ),
      ),
      usageModel: pulumi.decodeInput(map['usageModel'], pulumi.decodeString),
      vectorizeBindings: pulumi.decodeInput(
        map['vectorizeBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          GetPagesProjectsResultDeploymentConfigsProductionVectorizeBindings
              .fromMap,
        ),
      ),
      wranglerConfigHash: pulumi.decodeInput(
        map['wranglerConfigHash'],
        pulumi.decodeString,
      ),
    );
  }
}
