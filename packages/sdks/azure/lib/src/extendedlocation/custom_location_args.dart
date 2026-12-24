// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_location_authentication.dart';

/// {@template pulumi_extendedlocation_custom_location_custom_location_args_doc}
/// The set of arguments for CustomLocation.
/// {@endtemplate}
/// {@macro pulumi_extendedlocation_custom_location_custom_location_args_doc}
class const CustomLocationArgs({
  /// An `authentication` block as defined below.
  final pulumi.Input<CustomLocationAuthentication?>? authentication,

  /// Specifies the list of Cluster Extension IDs.
  required final pulumi.Input<List<String>> clusterExtensionIds,

  /// Specifies the display name of the Custom Location.
  final pulumi.Input<String?>? displayName,

  /// Specifies the host resource ID. Changing this forces a new resource to be created.
  required final pulumi.Input<String> hostResourceId,

  /// Specifies the host type of the Custom Location. The only possible values is `KubernetesCluster`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? hostType,

  /// Specifies the Azure location where the Custom Location should exist. Changing this forces a new Custom Location to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Custom Location. Changing this forces a new Custom Location to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the namespace of the Custom Location. Changing this forces a new Custom Location to be created.
  required final pulumi.Input<String> namespace,

  /// Specifies the name of the Resource Group where the Custom Location should exist. Changing this forces a new Custom Location to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            CustomLocationAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'clusterExtensionIds': clusterExtensionIds,
      'displayName': ?displayName,
      'hostResourceId': hostResourceId,
      'hostType': ?hostType,
      'location': ?location,
      'name': ?name,
      'namespace': namespace,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        CustomLocationAuthentication.fromMap,
      ),
      clusterExtensionIds: pulumi.decodeInput(
        map['clusterExtensionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hostResourceId: pulumi.decodeInput(
        map['hostResourceId'],
        pulumi.decodeString,
      ),
      hostType: pulumi.decodeOptionalInput(
        map['hostType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
