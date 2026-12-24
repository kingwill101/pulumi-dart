// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_managed_identity_properties.dart';
import 'security_services.dart';

/// {@template pulumi_cloudngfw_local_rulestack_args_doc}
/// The set of arguments for LocalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_local_rulestack_args_doc}
class const LocalRulestackArgs({
  /// subscription scope of global rulestack
  final pulumi.Input<List<String>?>? associatedSubscriptions,

  /// Mode for default rules creation
  final pulumi.Input<dynamic>? defaultMode,

  /// rulestack description
  final pulumi.Input<String?>? description,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<AzureResourceManagerManagedIdentityProperties?>? identity,

  /// LocalRulestack resource name
  final pulumi.Input<String?>? localRulestackName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// minimum version
  final pulumi.Input<String?>? minAppIdVersion,

  /// PanEtag info
  final pulumi.Input<String?>? panEtag,

  /// Rulestack Location, Required for GlobalRulestacks, Not for LocalRulestacks
  final pulumi.Input<String?>? panLocation,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Rulestack Type
  final pulumi.Input<dynamic>? scope,

  /// Security Profile
  final pulumi.Input<SecurityServices?>? securityServices,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedSubscriptions': ?associatedSubscriptions,
      'defaultMode': ?defaultMode,
      'description': ?description,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerManagedIdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'localRulestackName': ?localRulestackName,
      'location': ?location,
      'minAppIdVersion': ?minAppIdVersion,
      'panEtag': ?panEtag,
      'panLocation': ?panLocation,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'securityServices':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityServices,
            Map<String, dynamic>
          >(securityServices, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedSubscriptions: pulumi.decodeOptionalInput(
        map['associatedSubscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultMode: pulumi.decodeOptionalInput(
        map['defaultMode'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AzureResourceManagerManagedIdentityProperties.fromMap,
      ),
      localRulestackName: pulumi.decodeOptionalInput(
        map['localRulestackName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      minAppIdVersion: pulumi.decodeOptionalInput(
        map['minAppIdVersion'],
        pulumi.decodeString,
      ),
      panEtag: pulumi.decodeOptionalInput(map['panEtag'], pulumi.decodeString),
      panLocation: pulumi.decodeOptionalInput(
        map['panLocation'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
      securityServices: pulumi.decodeOptionalObjectInput(
        map['securityServices'],
        SecurityServices.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
