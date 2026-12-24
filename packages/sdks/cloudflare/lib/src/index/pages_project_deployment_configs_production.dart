// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pages_project_deployment_configs_production_ai_bindings.dart';
import 'pages_project_deployment_configs_production_analytics_engine_datasets.dart';
import 'pages_project_deployment_configs_production_d1_databases.dart';
import 'pages_project_deployment_configs_production_durable_object_namespaces.dart';
import 'pages_project_deployment_configs_production_env_vars.dart';
import 'pages_project_deployment_configs_production_hyperdrive_bindings.dart';
import 'pages_project_deployment_configs_production_kv_namespaces.dart';
import 'pages_project_deployment_configs_production_limits.dart';
import 'pages_project_deployment_configs_production_mtls_certificates.dart';
import 'pages_project_deployment_configs_production_placement.dart';
import 'pages_project_deployment_configs_production_queue_producers.dart';
import 'pages_project_deployment_configs_production_r2_buckets.dart';
import 'pages_project_deployment_configs_production_services.dart';
import 'pages_project_deployment_configs_production_vectorize_bindings.dart';

class const PagesProjectDeploymentConfigsProduction({
  /// Constellation bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionAiBindings>?
  >?
  aiBindings,

  /// Whether to always use the latest compatibility date for Pages Functions.
  final pulumi.Input<bool?>? alwaysUseLatestCompatibilityDate,

  /// Analytics Engine bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets>?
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
    Map<String, PagesProjectDeploymentConfigsProductionD1Databases>?
  >?
  d1Databases,

  /// Durable Object namespaces used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionDurableObjectNamespaces>?
  >?
  durableObjectNamespaces,

  /// Environment variables used for builds and Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionEnvVars>?
  >?
  envVars,

  /// Whether to fail open when the deployment config cannot be applied.
  final pulumi.Input<bool?>? failOpen,

  /// Hyperdrive bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionHyperdriveBindings>?
  >?
  hyperdriveBindings,

  /// KV namespaces used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionKvNamespaces>?
  >?
  kvNamespaces,

  /// Limits for Pages Functions.
  final pulumi.Input<PagesProjectDeploymentConfigsProductionLimits?>? limits,

  /// mTLS bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionMtlsCertificates>?
  >?
  mtlsCertificates,

  /// Placement setting used for Pages Functions.
  final pulumi.Input<PagesProjectDeploymentConfigsProductionPlacement?>?
  placement,

  /// Queue Producer bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionQueueProducers>?
  >?
  queueProducers,

  /// R2 buckets used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionR2Buckets>?
  >?
  r2Buckets,

  /// Services used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionServices>?
  >?
  services,

  /// The usage model for Pages Functions.
  /// Available values: "standard", "bundled", "unbound".
  final pulumi.Input<String?>? usageModel,

  /// Vectorize bindings used for Pages Functions.
  final pulumi.Input<
    Map<String, PagesProjectDeploymentConfigsProductionVectorizeBindings>?
  >?
  vectorizeBindings,

  /// Hash of the Wrangler configuration used for the deployment.
  final pulumi.Input<String?>? wranglerConfigHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiBindings':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionAiBindings>,
            Map<String, Map<String, dynamic>>
          >(
            aiBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionAiBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'alwaysUseLatestCompatibilityDate': ?alwaysUseLatestCompatibilityDate,
      'analyticsEngineDatasets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets
            >,
            Map<String, Map<String, dynamic>>
          >(
            analyticsEngineDatasets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'browsers': ?browsers,
      'buildImageMajorVersion': ?buildImageMajorVersion,
      'compatibilityDate': ?compatibilityDate,
      'compatibilityFlags': ?compatibilityFlags,
      'd1Databases':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionD1Databases>,
            Map<String, Map<String, dynamic>>
          >(
            d1Databases,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionD1Databases,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'durableObjectNamespaces':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsProductionDurableObjectNamespaces
            >,
            Map<String, Map<String, dynamic>>
          >(
            durableObjectNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionDurableObjectNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envVars':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionEnvVars>,
            Map<String, Map<String, dynamic>>
          >(
            envVars,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionEnvVars,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failOpen': ?failOpen,
      'hyperdriveBindings':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsProductionHyperdriveBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            hyperdriveBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionHyperdriveBindings,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kvNamespaces':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionKvNamespaces>,
            Map<String, Map<String, dynamic>>
          >(
            kvNamespaces,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionKvNamespaces,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigsProductionLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'mtlsCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsProductionMtlsCertificates
            >,
            Map<String, Map<String, dynamic>>
          >(
            mtlsCertificates,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionMtlsCertificates,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placement':
          ?pulumi.Input.mapOptionalInputValue<
            PagesProjectDeploymentConfigsProductionPlacement,
            Map<String, dynamic>
          >(placement, (value) => value.toMap()),
      'queueProducers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionQueueProducers>,
            Map<String, Map<String, dynamic>>
          >(
            queueProducers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionQueueProducers,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'r2Buckets':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionR2Buckets>,
            Map<String, Map<String, dynamic>>
          >(
            r2Buckets,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionR2Buckets,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, PagesProjectDeploymentConfigsProductionServices>,
            Map<String, Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionServices,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'usageModel': ?usageModel,
      'vectorizeBindings':
          ?pulumi.Input.mapOptionalInputValue<
            Map<
              String,
              PagesProjectDeploymentConfigsProductionVectorizeBindings
            >,
            Map<String, Map<String, dynamic>>
          >(
            vectorizeBindings,
            (value) =>
                pulumi.Input.encodeMapValues<
                  PagesProjectDeploymentConfigsProductionVectorizeBindings,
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
          PagesProjectDeploymentConfigsProductionAiBindings.fromMap,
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
          PagesProjectDeploymentConfigsProductionAnalyticsEngineDatasets
              .fromMap,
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
          PagesProjectDeploymentConfigsProductionD1Databases.fromMap,
        ),
      ),
      durableObjectNamespaces: pulumi.decodeOptionalInput(
        map['durableObjectNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionDurableObjectNamespaces
              .fromMap,
        ),
      ),
      envVars: pulumi.decodeOptionalInput(
        map['envVars'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionEnvVars.fromMap,
        ),
      ),
      failOpen: pulumi.decodeOptionalInput(map['failOpen'], pulumi.decodeBool),
      hyperdriveBindings: pulumi.decodeOptionalInput(
        map['hyperdriveBindings'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionHyperdriveBindings.fromMap,
        ),
      ),
      kvNamespaces: pulumi.decodeOptionalInput(
        map['kvNamespaces'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionKvNamespaces.fromMap,
        ),
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        PagesProjectDeploymentConfigsProductionLimits.fromMap,
      ),
      mtlsCertificates: pulumi.decodeOptionalInput(
        map['mtlsCertificates'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionMtlsCertificates.fromMap,
        ),
      ),
      placement: pulumi.decodeOptionalObjectInput(
        map['placement'],
        PagesProjectDeploymentConfigsProductionPlacement.fromMap,
      ),
      queueProducers: pulumi.decodeOptionalInput(
        map['queueProducers'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionQueueProducers.fromMap,
        ),
      ),
      r2Buckets: pulumi.decodeOptionalInput(
        map['r2Buckets'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionR2Buckets.fromMap,
        ),
      ),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectMap(
          value,
          PagesProjectDeploymentConfigsProductionServices.fromMap,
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
          PagesProjectDeploymentConfigsProductionVectorizeBindings.fromMap,
        ),
      ),
      wranglerConfigHash: pulumi.decodeOptionalInput(
        map['wranglerConfigHash'],
        pulumi.decodeString,
      ),
    );
  }
}
