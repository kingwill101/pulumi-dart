// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_deployment_auto_scale_profile.dart';
import 'get_deployment_frontend_private.dart';
import 'get_deployment_frontend_public.dart';
import 'get_deployment_identity.dart';
import 'get_deployment_logging_storage_account.dart';
import 'get_deployment_network_interface.dart';
import 'get_deployment_web_application_firewall.dart';

/// Result data returned by getDeployment.
class const GetDeploymentResult({
  /// An `autoScaleProfile` block as defined below.
  final List<GetDeploymentAutoScaleProfile>? autoScaleProfiles,

  /// The automatic upgrade channel for this NGINX deployment.
  final String? automaticUpgradeChannel,

  /// The number of NGINX capacity units for this NGINX Deployment.
  final int? capacity,

  /// The dataplane API endpoint of the NGINX Deployment.
  final String? dataplaneApiEndpoint,
  final bool? diagnoseSupportEnabled,

  /// Preferred email associated with the NGINX Deployment.
  final String? email,

  /// A `frontendPrivate` block as defined below.
  final List<GetDeploymentFrontendPrivate>? frontendPrivates,

  /// A `frontendPublic` block as defined below.
  final List<GetDeploymentFrontendPublic>? frontendPublics,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A `identity` block as defined below.
  final List<GetDeploymentIdentity>? identities,

  /// The list of Public IP Resource IDs for this NGINX Deployment.
  final String? ipAddress,

  /// The Azure Region where the NGINX Deployment exists.
  final String? location,
  final List<GetDeploymentLoggingStorageAccount>? loggingStorageAccounts,
  final String? managedResourceGroup,

  /// Name of the autoscaling profile.
  final String? name,

  /// A `networkInterface` block as defined below.
  final List<GetDeploymentNetworkInterface>? networkInterfaces,

  /// NGINX version of the Deployment.
  final String? nginxVersion,
  final String? resourceGroupName,

  /// The NGINX Deployment SKU.
  final String? sku,

  /// A mapping of tags assigned to the NGINX Deployment.
  final Map<String, String>? tags,

  /// A `webApplicationFirewall` block as defined below.
  final List<GetDeploymentWebApplicationFirewall>? webApplicationFirewalls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoScaleProfiles': ?switch (autoScaleProfiles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeploymentAutoScaleProfile,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'automaticUpgradeChannel': ?automaticUpgradeChannel,
      'capacity': ?capacity,
      'dataplaneApiEndpoint': ?dataplaneApiEndpoint,
      'diagnoseSupportEnabled': ?diagnoseSupportEnabled,
      'email': ?email,
      'frontendPrivates': ?switch (frontendPrivates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeploymentFrontendPrivate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'frontendPublics': ?switch (frontendPublics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeploymentFrontendPublic,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDeploymentIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'ipAddress': ?ipAddress,
      'location': ?location,
      'loggingStorageAccounts': ?switch (loggingStorageAccounts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeploymentLoggingStorageAccount,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'managedResourceGroup': ?managedResourceGroup,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeploymentNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'nginxVersion': ?nginxVersion,
      'resourceGroupName': ?resourceGroupName,
      'sku': ?sku,
      'tags': ?tags,
      'webApplicationFirewalls': ?switch (webApplicationFirewalls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDeploymentWebApplicationFirewall,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoScaleProfiles: pulumi.decodeOptional(
        map['autoScaleProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentAutoScaleProfile.fromMap,
        ),
      ),
      automaticUpgradeChannel: pulumi.decodeOptional(
        map['automaticUpgradeChannel'],
        pulumi.decodeString,
      ),
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      dataplaneApiEndpoint: pulumi.decodeOptional(
        map['dataplaneApiEndpoint'],
        pulumi.decodeString,
      ),
      diagnoseSupportEnabled: pulumi.decodeOptional(
        map['diagnoseSupportEnabled'],
        pulumi.decodeBool,
      ),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      frontendPrivates: pulumi.decodeOptional(
        map['frontendPrivates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentFrontendPrivate.fromMap,
        ),
      ),
      frontendPublics: pulumi.decodeOptional(
        map['frontendPublics'],
        (value) =>
            pulumi.decodeObjectList(value, GetDeploymentFrontendPublic.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetDeploymentIdentity.fromMap),
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loggingStorageAccounts: pulumi.decodeOptional(
        map['loggingStorageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentLoggingStorageAccount.fromMap,
        ),
      ),
      managedResourceGroup: pulumi.decodeOptional(
        map['managedResourceGroup'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentNetworkInterface.fromMap,
        ),
      ),
      nginxVersion: pulumi.decodeOptional(
        map['nginxVersion'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webApplicationFirewalls: pulumi.decodeOptional(
        map['webApplicationFirewalls'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDeploymentWebApplicationFirewall.fromMap,
        ),
      ),
    );
  }
}
