// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_resource_manager_managed_identity_properties.dart';
import 'security_services.dart';

/// {@template pulumi_cloudngfw_global_rulestack_args_doc}
/// The set of arguments for GlobalRulestack.
/// {@endtemplate}
/// {@macro pulumi_cloudngfw_global_rulestack_args_doc}
class const GlobalRulestackArgs({
  /// subscription scope of global rulestack
  final pulumi.Input<List<String>?>? associatedSubscriptions,

  /// Mode for default rules creation
  final pulumi.Input<dynamic>? defaultMode,

  /// rulestack description
  final pulumi.Input<String?>? description,

  /// GlobalRulestack resource name
  final pulumi.Input<String?>? globalRulestackName,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<AzureResourceManagerManagedIdentityProperties?>? identity,

  /// Global Location
  final pulumi.Input<String?>? location,

  /// minimum version
  final pulumi.Input<String?>? minAppIdVersion,

  /// PanEtag info
  final pulumi.Input<String?>? panEtag,

  /// Rulestack Location, Required for GlobalRulestacks, Not for LocalRulestacks
  final pulumi.Input<String?>? panLocation,

  /// Rulestack Type
  final pulumi.Input<dynamic>? scope,

  /// Security Profile
  final pulumi.Input<SecurityServices?>? securityServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedSubscriptions': ?associatedSubscriptions,
      'defaultMode': ?defaultMode,
      'description': ?description,
      'globalRulestackName': ?globalRulestackName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AzureResourceManagerManagedIdentityProperties,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'minAppIdVersion': ?minAppIdVersion,
      'panEtag': ?panEtag,
      'panLocation': ?panLocation,
      'scope': ?scope,
      'securityServices':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityServices,
            Map<String, dynamic>
          >(securityServices, (value) => value.toMap()),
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
      globalRulestackName: pulumi.decodeOptionalInput(
        map['globalRulestackName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AzureResourceManagerManagedIdentityProperties.fromMap,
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
      scope: pulumi.decodeOptionalInput(map['scope'], (value) => value),
      securityServices: pulumi.decodeOptionalObjectInput(
        map['securityServices'],
        SecurityServices.fromMap,
      ),
    );
  }
}
