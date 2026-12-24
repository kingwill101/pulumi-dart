// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_alert.dart';
import 'app_spec_database.dart';
import 'app_spec_domain_name.dart';
import 'app_spec_egress.dart';
import 'app_spec_env.dart';
import 'app_spec_function.dart';
import 'app_spec_ingress.dart';
import 'app_spec_job.dart';
import 'app_spec_maintenance.dart';
import 'app_spec_service.dart';
import 'app_spec_static_site.dart';
import 'app_spec_vpc.dart';
import 'app_spec_worker.dart';

class const AppSpec({
  /// Describes an alert policy for the component.
  final pulumi.Input<List<AppSpecAlert>?>? alerts,
  final pulumi.Input<List<AppSpecDatabase>?>? databases,

  /// A boolean indicating whether to disable the edge cache for this app. Default: `false`. Available only for non-static sites. Requires custom domains and applies to all the domains of the app.
  final pulumi.Input<bool?>? disableEdgeCache,

  /// A boolean indicating whether to disable email obfuscation for this app. Default: `false`. Requires custom domains and applies to all the domains of the app.
  final pulumi.Input<bool?>? disableEmailObfuscation,

  /// Describes a domain where the application will be made available.
  final pulumi.Input<List<AppSpecDomainName>?>? domainNames,
  final pulumi.Input<List<String>?>? domains,

  /// Specification for app egress configurations.
  final pulumi.Input<List<AppSpecEgress>?>? egresses,

  /// A boolean, when set to `true`, enables enhanced analyzing of incoming traffic to prevent layer 7 DDoS attacks. Default: `false`. Requires custom domains and applies to all the domains of the app.
  final pulumi.Input<bool?>? enhancedThreatControlEnabled,

  /// Describes an environment variable made available to an app competent.
  final pulumi.Input<List<AppSpecEnv>?>? envs,

  /// A list of the features applied to the app. The default buildpack can be overridden here. List of available buildpacks can be found using the [doctl CLI](https://docs.digitalocean.com/reference/doctl/reference/apps/list-buildpacks/)
  final pulumi.Input<List<String>?>? features,
  final pulumi.Input<List<AppSpecFunction>?>? functions,

  /// Specification for component routing, rewrites, and redirects.
  final pulumi.Input<AppSpecIngress?>? ingress,
  final pulumi.Input<List<AppSpecJob>?>? jobs,

  /// Specification to configure maintenance settings for the app, such as maintenance mode and archiving the app.
  final pulumi.Input<AppSpecMaintenance?>? maintenance,

  /// The name of the component.
  required final pulumi.Input<String> name,

  /// The slug for the DigitalOcean data center region hosting the app.
  final pulumi.Input<String?>? region,
  final pulumi.Input<List<AppSpecService>?>? services,
  final pulumi.Input<List<AppSpecStaticSite>?>? staticSites,

  /// Specification for VPC.
  final pulumi.Input<List<AppSpecVpc>?>? vpcs,
  final pulumi.Input<List<AppSpecWorker>?>? workers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecAlert>,
            List<Map<String, dynamic>>
          >(
            alerts,
            (value) =>
                pulumi.Input.encodeList<AppSpecAlert, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'databases':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecDatabase>,
            List<Map<String, dynamic>>
          >(
            databases,
            (value) =>
                pulumi.Input.encodeList<AppSpecDatabase, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'disableEdgeCache': ?disableEdgeCache,
      'disableEmailObfuscation': ?disableEmailObfuscation,
      'domainNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecDomainName>,
            List<Map<String, dynamic>>
          >(
            domainNames,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecDomainName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domains': ?domains,
      'egresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecEgress>,
            List<Map<String, dynamic>>
          >(
            egresses,
            (value) =>
                pulumi.Input.encodeList<AppSpecEgress, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'enhancedThreatControlEnabled': ?enhancedThreatControlEnabled,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<AppSpecEnv, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'features': ?features,
      'functions':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecFunction>,
            List<Map<String, dynamic>>
          >(
            functions,
            (value) =>
                pulumi.Input.encodeList<AppSpecFunction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecIngress,
            Map<String, dynamic>
          >(ingress, (value) => value.toMap()),
      'jobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecJob>,
            List<Map<String, dynamic>>
          >(
            jobs,
            (value) =>
                pulumi.Input.encodeList<AppSpecJob, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'maintenance':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecMaintenance,
            Map<String, dynamic>
          >(maintenance, (value) => value.toMap()),
      'name': name,
      'region': ?region,
      'services':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecService>,
            List<Map<String, dynamic>>
          >(
            services,
            (value) =>
                pulumi.Input.encodeList<AppSpecService, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'staticSites':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecStaticSite>,
            List<Map<String, dynamic>>
          >(
            staticSites,
            (value) =>
                pulumi.Input.encodeList<
                  AppSpecStaticSite,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecVpc>,
            List<Map<String, dynamic>>
          >(
            vpcs,
            (value) =>
                pulumi.Input.encodeList<AppSpecVpc, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'workers':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSpecWorker>,
            List<Map<String, dynamic>>
          >(
            workers,
            (value) =>
                pulumi.Input.encodeList<AppSpecWorker, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alerts: pulumi.decodeOptionalInput(
        map['alerts'],
        (value) => pulumi.decodeObjectList(value, AppSpecAlert.fromMap),
      ),
      databases: pulumi.decodeOptionalInput(
        map['databases'],
        (value) => pulumi.decodeObjectList(value, AppSpecDatabase.fromMap),
      ),
      disableEdgeCache: pulumi.decodeOptionalInput(
        map['disableEdgeCache'],
        pulumi.decodeBool,
      ),
      disableEmailObfuscation: pulumi.decodeOptionalInput(
        map['disableEmailObfuscation'],
        pulumi.decodeBool,
      ),
      domainNames: pulumi.decodeOptionalInput(
        map['domainNames'],
        (value) => pulumi.decodeObjectList(value, AppSpecDomainName.fromMap),
      ),
      domains: pulumi.decodeOptionalInput(
        map['domains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      egresses: pulumi.decodeOptionalInput(
        map['egresses'],
        (value) => pulumi.decodeObjectList(value, AppSpecEgress.fromMap),
      ),
      enhancedThreatControlEnabled: pulumi.decodeOptionalInput(
        map['enhancedThreatControlEnabled'],
        pulumi.decodeBool,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(value, AppSpecEnv.fromMap),
      ),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functions: pulumi.decodeOptionalInput(
        map['functions'],
        (value) => pulumi.decodeObjectList(value, AppSpecFunction.fromMap),
      ),
      ingress: pulumi.decodeOptionalObjectInput(
        map['ingress'],
        AppSpecIngress.fromMap,
      ),
      jobs: pulumi.decodeOptionalInput(
        map['jobs'],
        (value) => pulumi.decodeObjectList(value, AppSpecJob.fromMap),
      ),
      maintenance: pulumi.decodeOptionalObjectInput(
        map['maintenance'],
        AppSpecMaintenance.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      services: pulumi.decodeOptionalInput(
        map['services'],
        (value) => pulumi.decodeObjectList(value, AppSpecService.fromMap),
      ),
      staticSites: pulumi.decodeOptionalInput(
        map['staticSites'],
        (value) => pulumi.decodeObjectList(value, AppSpecStaticSite.fromMap),
      ),
      vpcs: pulumi.decodeOptionalInput(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(value, AppSpecVpc.fromMap),
      ),
      workers: pulumi.decodeOptionalInput(
        map['workers'],
        (value) => pulumi.decodeObjectList(value, AppSpecWorker.fromMap),
      ),
    );
  }
}
