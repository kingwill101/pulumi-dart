// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_policy_identity.dart';
import 'properties_encryption.dart';
import 'properties_lockbox.dart';
import 'properties_network_injection.dart';

/// {@template pulumi_powerplatform_enterprise_policy_args_doc}
/// The set of arguments for EnterprisePolicy.
/// {@endtemplate}
/// {@macro pulumi_powerplatform_enterprise_policy_args_doc}
class const EnterprisePolicyArgs({
  /// The encryption settings for a configuration store.
  final pulumi.Input<PropertiesEncryption?>? encryption,

  /// The EnterprisePolicy name.
  final pulumi.Input<String?>? enterprisePolicyName,

  /// The health status of the resource.
  final pulumi.Input<dynamic>? healthStatus,

  /// The identity of the EnterprisePolicy.
  final pulumi.Input<EnterprisePolicyIdentity?>? identity,

  /// The kind (type) of Enterprise Policy.
  required final pulumi.Input<dynamic> kind,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Settings concerning lockbox.
  final pulumi.Input<PropertiesLockbox?>? lockbox,

  /// Settings concerning network injection.
  final pulumi.Input<PropertiesNetworkInjection?>? networkInjection,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            PropertiesEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'enterprisePolicyName': ?enterprisePolicyName,
      'healthStatus': ?healthStatus,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EnterprisePolicyIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': kind,
      'location': ?location,
      'lockbox':
          ?pulumi.Input.mapOptionalInputValue<
            PropertiesLockbox,
            Map<String, dynamic>
          >(lockbox, (value) => value.toMap()),
      'networkInjection':
          ?pulumi.Input.mapOptionalInputValue<
            PropertiesNetworkInjection,
            Map<String, dynamic>
          >(networkInjection, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        PropertiesEncryption.fromMap,
      ),
      enterprisePolicyName: pulumi.decodeOptionalInput(
        map['enterprisePolicyName'],
        pulumi.decodeString,
      ),
      healthStatus: pulumi.decodeOptionalInput(
        map['healthStatus'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EnterprisePolicyIdentity.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      lockbox: pulumi.decodeOptionalObjectInput(
        map['lockbox'],
        PropertiesLockbox.fromMap,
      ),
      networkInjection: pulumi.decodeOptionalObjectInput(
        map['networkInjection'],
        PropertiesNetworkInjection.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
