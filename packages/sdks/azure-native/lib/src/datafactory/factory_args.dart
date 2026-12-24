// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_configuration.dart';
import 'factory_identity.dart';
import 'global_parameter_specification.dart';
import 'purview_configuration.dart';

/// {@template pulumi_datafactory_factory_args_doc}
/// The set of arguments for Factory.
/// {@endtemplate}
/// {@macro pulumi_datafactory_factory_args_doc}
class const FactoryArgs({
  /// Properties to enable Customer Managed Key for the factory.
  final pulumi.Input<EncryptionConfiguration?>? encryption,

  /// The factory name.
  final pulumi.Input<String?>? factoryName,

  /// List of parameters for factory.
  final pulumi.Input<Map<String, GlobalParameterSpecification>?>?
  globalParameters,

  /// Managed service identity of the factory.
  final pulumi.Input<FactoryIdentity?>? identity,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// Whether or not public network access is allowed for the data factory.
  final pulumi.Input<dynamic>? publicNetworkAccess,

  /// Purview information of the factory.
  final pulumi.Input<PurviewConfiguration?>? purviewConfiguration,

  /// Git repo information of the factory.
  final pulumi.Input<dynamic>? repoConfiguration,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfiguration,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'factoryName': ?factoryName,
      'globalParameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, GlobalParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            globalParameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  GlobalParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FactoryIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'publicNetworkAccess': ?publicNetworkAccess,
      'purviewConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PurviewConfiguration,
            Map<String, dynamic>
          >(purviewConfiguration, (value) => value.toMap()),
      'repoConfiguration': ?repoConfiguration,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        EncryptionConfiguration.fromMap,
      ),
      factoryName: pulumi.decodeOptionalInput(
        map['factoryName'],
        pulumi.decodeString,
      ),
      globalParameters: pulumi.decodeOptionalInput(
        map['globalParameters'],
        (value) =>
            pulumi.decodeObjectMap(value, GlobalParameterSpecification.fromMap),
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FactoryIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      purviewConfiguration: pulumi.decodeOptionalObjectInput(
        map['purviewConfiguration'],
        PurviewConfiguration.fromMap,
      ),
      repoConfiguration: pulumi.decodeOptionalInput(
        map['repoConfiguration'],
        (value) => value,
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
