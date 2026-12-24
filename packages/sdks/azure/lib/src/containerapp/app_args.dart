// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_dapr.dart';
import 'app_identity.dart';
import 'app_ingress.dart';
import 'app_registry.dart';
import 'app_secret.dart';
import 'app_template.dart';

/// {@template pulumi_containerapp_app_app_args_doc}
/// The set of arguments for App.
/// {@endtemplate}
/// {@macro pulumi_containerapp_app_app_args_doc}
class const AppArgs({
  /// The ID of the Container App Environment within which this Container App should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> containerAppEnvironmentId,

  /// A `dapr` block as detailed below.
  final pulumi.Input<AppDapr?>? dapr,

  /// An `identity` block as detailed below.
  final pulumi.Input<AppIdentity?>? identity,

  /// An `ingress` block as detailed below.
  final pulumi.Input<AppIngress?>? ingress,

  /// The maximum of inactive revisions allowed for this Container App.
  final pulumi.Input<int?>? maxInactiveRevisions,

  /// The name for this Container App. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `registry` block as detailed below.
  final pulumi.Input<List<AppRegistry>?>? registries,

  /// The name of the resource group in which the Container App Environment is to be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The revisions operational mode for the Container App. Possible values include `Single` and `Multiple`. In `Single` mode, a single revision is in operation at any given time. In `Multiple` mode, more than one revision can be active at a time and can be configured with load distribution via the `trafficWeight` block in the `ingress` configuration.
  required final pulumi.Input<String> revisionMode,

  /// One or more `secret` block as detailed below.
  final pulumi.Input<List<AppSecret>?>? secrets,

  /// A mapping of tags to assign to the Container App.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `template` block as detailed below.
  required final pulumi.Input<AppTemplate> template,

  /// The name of the Workload Profile in the Container App Environment to place this Container App.
  ///
  /// &gt; **Note:** Omit this value to use the default `Consumption` Workload Profile.
  final pulumi.Input<String?>? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': containerAppEnvironmentId,
      'dapr':
          ?pulumi.Input.mapOptionalInputValue<AppDapr, Map<String, dynamic>>(
            dapr,
            (value) => value.toMap(),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AppIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<AppIngress, Map<String, dynamic>>(
            ingress,
            (value) => value.toMap(),
          ),
      'maxInactiveRevisions': ?maxInactiveRevisions,
      'name': ?name,
      'registries':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppRegistry>,
            List<Map<String, dynamic>>
          >(
            registries,
            (value) =>
                pulumi.Input.encodeList<AppRegistry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resourceGroupName': resourceGroupName,
      'revisionMode': revisionMode,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<AppSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) => pulumi.Input.encodeList<AppSecret, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'tags': ?tags,
      'template': pulumi.Input.mapInputValue<AppTemplate, Map<String, dynamic>>(
        template,
        (value) => value.toMap(),
      ),
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeInput(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      dapr: pulumi.decodeOptionalObjectInput(map['dapr'], AppDapr.fromMap),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AppIdentity.fromMap,
      ),
      ingress: pulumi.decodeOptionalObjectInput(
        map['ingress'],
        AppIngress.fromMap,
      ),
      maxInactiveRevisions: pulumi.decodeOptionalInput(
        map['maxInactiveRevisions'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      registries: pulumi.decodeOptionalInput(
        map['registries'],
        (value) => pulumi.decodeObjectList(value, AppRegistry.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revisionMode: pulumi.decodeInput(
        map['revisionMode'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, AppSecret.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeObjectInput(map['template'], AppTemplate.fromMap),
      workloadProfileName: pulumi.decodeOptionalInput(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
