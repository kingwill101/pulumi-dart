// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_dapr.dart';
import 'get_app_identity.dart';
import 'get_app_ingress.dart';
import 'get_app_registry.dart';
import 'get_app_secret.dart';
import 'get_app_template.dart';

/// Result data returned by getApp.
class const GetAppResult({
  /// The ID of the Container App Environment this Container App is linked to.
  final String? containerAppEnvironmentId,
  final String? customDomainVerificationId,

  /// A `dapr` block as detailed below.
  final List<GetAppDapr>? daprs,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Resource ID for the User Assigned Managed identity to use when pulling from the Container Registry.
  final List<GetAppIdentity>? identities,

  /// An `ingress` block as detailed below.
  final List<GetAppIngress>? ingresses,
  final String? latestRevisionFqdn,
  final String? latestRevisionName,
  final String? location,

  /// The max inactive revisions for this Container App.
  final int? maxInactiveRevisions,

  /// Name for the IP restriction rule.
  final String? name,
  final List<String>? outboundIpAddresses,
  final bool? readSecrets,

  /// A `registry` block as detailed below.
  final List<GetAppRegistry>? registries,
  final String? resourceGroupName,

  /// The revision mode of the Container App.
  final String? revisionMode,

  /// One or more `secret` block as detailed below.
  final List<GetAppSecret>? secrets,

  /// A mapping of tags to assign to the Container App.
  final Map<String, String>? tags,

  /// A `template` block as detailed below.
  final List<GetAppTemplate>? templates,

  /// The name of the Workload Profile in the Container App Environment in which this Container App is running.
  final String? workloadProfileName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerAppEnvironmentId': ?containerAppEnvironmentId,
      'customDomainVerificationId': ?customDomainVerificationId,
      'daprs': ?switch (daprs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppDapr, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ingresses': ?switch (ingresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppIngress, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'latestRevisionFqdn': ?latestRevisionFqdn,
      'latestRevisionName': ?latestRevisionName,
      'location': ?location,
      'maxInactiveRevisions': ?maxInactiveRevisions,
      'name': ?name,
      'outboundIpAddresses': ?outboundIpAddresses,
      'readSecrets': ?readSecrets,
      'registries': ?switch (registries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppRegistry, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'resourceGroupName': ?resourceGroupName,
      'revisionMode': ?revisionMode,
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppSecret, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'templates': ?switch (templates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAppTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'workloadProfileName': ?workloadProfileName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerAppEnvironmentId: pulumi.decodeOptional(
        map['containerAppEnvironmentId'],
        pulumi.decodeString,
      ),
      customDomainVerificationId: pulumi.decodeOptional(
        map['customDomainVerificationId'],
        pulumi.decodeString,
      ),
      daprs: pulumi.decodeOptional(
        map['daprs'],
        (value) => pulumi.decodeObjectList(value, GetAppDapr.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetAppIdentity.fromMap),
      ),
      ingresses: pulumi.decodeOptional(
        map['ingresses'],
        (value) => pulumi.decodeObjectList(value, GetAppIngress.fromMap),
      ),
      latestRevisionFqdn: pulumi.decodeOptional(
        map['latestRevisionFqdn'],
        pulumi.decodeString,
      ),
      latestRevisionName: pulumi.decodeOptional(
        map['latestRevisionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maxInactiveRevisions: pulumi.decodeOptional(
        map['maxInactiveRevisions'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundIpAddresses: pulumi.decodeOptional(
        map['outboundIpAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      readSecrets: pulumi.decodeOptional(map['readSecrets'], pulumi.decodeBool),
      registries: pulumi.decodeOptional(
        map['registries'],
        (value) => pulumi.decodeObjectList(value, GetAppRegistry.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revisionMode: pulumi.decodeOptional(
        map['revisionMode'],
        pulumi.decodeString,
      ),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, GetAppSecret.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templates: pulumi.decodeOptional(
        map['templates'],
        (value) => pulumi.decodeObjectList(value, GetAppTemplate.fromMap),
      ),
      workloadProfileName: pulumi.decodeOptional(
        map['workloadProfileName'],
        pulumi.decodeString,
      ),
    );
  }
}
