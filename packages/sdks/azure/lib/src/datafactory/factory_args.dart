// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'factory_github_configuration.dart';
import 'factory_global_parameter.dart';
import 'factory_identity.dart';
import 'factory_vsts_configuration.dart';

/// {@template pulumi_datafactory_factory_factory_args_doc}
/// The set of arguments for Factory.
/// {@endtemplate}
/// {@macro pulumi_datafactory_factory_factory_args_doc}
class const FactoryArgs({
  /// Specifies the Azure Key Vault Key ID to be used as the Customer Managed Key (CMK) for double encryption. Required with user assigned identity.
  final pulumi.Input<String?>? customerManagedKeyId,

  /// Specifies the ID of the user assigned identity associated with the Customer Managed Key. Must be supplied at factory creation if `customerManagedKeyId` is set. Can be left empty once factory is created to use the system assigned identity. See the [Microsoft documentation](https://learn.microsoft.com/en-us/azure/data-factory/enable-customer-managed-key) for more information.
  final pulumi.Input<String?>? customerManagedKeyIdentityId,

  /// A `githubConfiguration` block as defined below.
  final pulumi.Input<FactoryGithubConfiguration?>? githubConfiguration,

  /// A list of `globalParameter` blocks as defined above.
  final pulumi.Input<List<FactoryGlobalParameter>?>? globalParameters,

  /// An `identity` block as defined below.
  final pulumi.Input<FactoryIdentity?>? identity,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Is Managed Virtual Network enabled?
  final pulumi.Input<bool?>? managedVirtualNetworkEnabled,

  /// Specifies the name of the Data Factory. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// Is the Data Factory visible to the public network? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkEnabled,

  /// Specifies the ID of the purview account resource associated with the Data Factory.
  final pulumi.Input<String?>? purviewId,

  /// The name of the resource group in which to create the Data Factory. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `vstsConfiguration` block as defined below.
  final pulumi.Input<FactoryVstsConfiguration?>? vstsConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerManagedKeyId': ?customerManagedKeyId,
      'customerManagedKeyIdentityId': ?customerManagedKeyIdentityId,
      'githubConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FactoryGithubConfiguration,
            Map<String, dynamic>
          >(githubConfiguration, (value) => value.toMap()),
      'globalParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<FactoryGlobalParameter>,
            List<Map<String, dynamic>>
          >(
            globalParameters,
            (value) =>
                pulumi.Input.encodeList<
                  FactoryGlobalParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FactoryIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedVirtualNetworkEnabled': ?managedVirtualNetworkEnabled,
      'name': ?name,
      'publicNetworkEnabled': ?publicNetworkEnabled,
      'purviewId': ?purviewId,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vstsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FactoryVstsConfiguration,
            Map<String, dynamic>
          >(vstsConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerManagedKeyId: pulumi.decodeOptionalInput(
        map['customerManagedKeyId'],
        pulumi.decodeString,
      ),
      customerManagedKeyIdentityId: pulumi.decodeOptionalInput(
        map['customerManagedKeyIdentityId'],
        pulumi.decodeString,
      ),
      githubConfiguration: pulumi.decodeOptionalObjectInput(
        map['githubConfiguration'],
        FactoryGithubConfiguration.fromMap,
      ),
      globalParameters: pulumi.decodeOptionalInput(
        map['globalParameters'],
        (value) =>
            pulumi.decodeObjectList(value, FactoryGlobalParameter.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FactoryIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedVirtualNetworkEnabled: pulumi.decodeOptionalInput(
        map['managedVirtualNetworkEnabled'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkEnabled'],
        pulumi.decodeBool,
      ),
      purviewId: pulumi.decodeOptionalInput(
        map['purviewId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vstsConfiguration: pulumi.decodeOptionalObjectInput(
        map['vstsConfiguration'],
        FactoryVstsConfiguration.fromMap,
      ),
    );
  }
}
