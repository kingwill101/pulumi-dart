// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration.dart';
import 'container_app_patching_configuration.dart';
import 'extended_location.dart';
import 'managed_service_identity.dart';
import 'template.dart';

/// {@template pulumi_app_container_app_args_doc}
/// The set of arguments for ContainerApp.
/// {@endtemplate}
/// {@macro pulumi_app_container_app_args_doc}
class const ContainerAppArgs({
  /// Non versioned Container App configuration properties.
  final pulumi.Input<Configuration?>? configuration,

  /// Name of the Container App.
  final pulumi.Input<String?>? containerAppName,

  /// Resource ID of environment.
  final pulumi.Input<String?>? environmentId,

  /// The complex type of the extended location.
  final pulumi.Input<ExtendedLocation?>? extendedLocation,

  /// managed identities for the Container App to interact with other Azure services without maintaining any secrets or credentials in code.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Metadata used to render different experiences for resources of the same type; e.g. WorkflowApp is a kind of Microsoft.App/ContainerApps type. If supported, the resource provider must validate and persist this value.
  final pulumi.Input<dynamic>? kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final pulumi.Input<String?>? managedBy,

  /// Deprecated. Resource ID of the Container App's environment.
  final pulumi.Input<String?>? managedEnvironmentId,

  /// Container App auto patch configuration.
  final pulumi.Input<ContainerAppPatchingConfiguration?>? patchingConfiguration,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Container App versioned application definition.
  final pulumi.Input<Template?>? template,

  /// Workload profile name to pin for container app execution.
  final pulumi.Input<String?>? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            Configuration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'containerAppName': ?containerAppName,
      'environmentId': ?environmentId,
      'extendedLocation':
          ?pulumi.Input.mapOptionalInputValue<
            ExtendedLocation,
            Map<String, dynamic>
          >(extendedLocation, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': ?kind,
      'location': ?location,
      'managedBy': ?managedBy,
      'managedEnvironmentId': ?managedEnvironmentId,
      'patchingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerAppPatchingConfiguration,
            Map<String, dynamic>
          >(patchingConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'template':
          ?pulumi.Input.mapOptionalInputValue<Template, Map<String, dynamic>>(
            template,
            (value) => value.toMap(),
          ),
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        Configuration.fromMap,
      ),
      containerAppName: pulumi.decodeOptionalInput(
        map['containerAppName'],
        pulumi.decodeString,
      ),
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeOptionalObjectInput(
        map['extendedLocation'],
        ExtendedLocation.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      managedEnvironmentId: pulumi.decodeOptionalInput(
        map['managedEnvironmentId'],
        pulumi.decodeString,
      ),
      patchingConfiguration: pulumi.decodeOptionalObjectInput(
        map['patchingConfiguration'],
        ContainerAppPatchingConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        Template.fromMap,
      ),
      workloadProfileName: pulumi.decodeOptionalInput(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
