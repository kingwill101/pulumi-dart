// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_location_properties_authentication.dart';
import 'identity.dart';

/// {@template pulumi_extendedlocation_custom_location_args_doc}
/// The set of arguments for CustomLocation.
/// {@endtemplate}
/// {@macro pulumi_extendedlocation_custom_location_args_doc}
class const CustomLocationArgs({
  /// This is optional input that contains the authentication that should be used to generate the namespace.
  final pulumi.Input<CustomLocationPropertiesAuthentication?>? authentication,

  /// Contains the reference to the add-on that contains charts to deploy CRDs and operators.
  final pulumi.Input<List<String>?>? clusterExtensionIds,

  /// Display name for the Custom Locations location.
  final pulumi.Input<String?>? displayName,

  /// Connected Cluster or AKS Cluster. The Custom Locations RP will perform a checkAccess API for listAdminCredentials permissions.
  final pulumi.Input<String?>? hostResourceId,

  /// Type of host the Custom Locations is referencing (Kubernetes, etc...).
  final pulumi.Input<dynamic>? hostType,

  /// Identity for the resource.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Kubernetes namespace that will be created on the specified cluster.
  final pulumi.Input<String?>? namespace,

  /// Provisioning State for the Custom Location.
  final pulumi.Input<String?>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Custom Locations name.
  final pulumi.Input<String?>? resourceName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            CustomLocationPropertiesAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'clusterExtensionIds': ?clusterExtensionIds,
      'displayName': ?displayName,
      'hostResourceId': ?hostResourceId,
      'hostType': ?hostType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'namespace': ?namespace,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'resourceName': ?resourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        CustomLocationPropertiesAuthentication.fromMap,
      ),
      clusterExtensionIds: pulumi.decodeOptionalInput(
        map['clusterExtensionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostResourceId: pulumi.decodeOptionalInput(
        map['hostResourceId'],
        pulumi.decodeString,
      ),
      hostType: pulumi.decodeOptionalInput(map['hostType'], (value) => value),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeOptionalInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
