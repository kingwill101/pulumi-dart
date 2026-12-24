import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_deployment_resource_reference.dart';
import 'secret_deployment_resource_reference.dart';

/// NetworkFunction with no secrets.
class const NetworkFunctionValueWithoutSecrets({
  /// Indicates if software updates are allowed during deployment.
  final pulumi.Input<bool?>? allowSoftwareUpdate,

  /// The secret type which indicates if secret or not.
  /// Expected value is 'Open'.
  required final pulumi.Input<String> configurationType,

  /// The JSON-serialized deployment values from the user.
  final pulumi.Input<String?>? deploymentValues,

  /// The network function definition group name for the network function.
  final pulumi.Input<String?>? networkFunctionDefinitionGroupName,

  /// The location of the network function definition offering.
  final pulumi.Input<String?>? networkFunctionDefinitionOfferingLocation,

  /// The network function definition version for the network function.
  final pulumi.Input<String?>? networkFunctionDefinitionVersion,

  /// The network function definition version resource reference.
  final pulumi.Input<dynamic>?
  networkFunctionDefinitionVersionResourceReference,

  /// The nfviId for the network function.
  final pulumi.Input<String?>? nfviId,

  /// The nfvi type for the network function.
  final pulumi.Input<dynamic>? nfviType,

  /// The publisher name for the network function.
  final pulumi.Input<String?>? publisherName,

  /// The scope of the publisher.
  final pulumi.Input<dynamic>? publisherScope,

  /// The role configuration override values from the user.
  final pulumi.Input<List<String>?>? roleOverrideValues,
}) {
  /// Typed view of [networkFunctionDefinitionVersionResourceReference].
  pulumi.Output<
    NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion?
  >?
  get networkFunctionDefinitionVersionResourceReferenceValue =>
      switch (networkFunctionDefinitionVersionResourceReference) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion?
          >(
            input,
            (value) => value == null
                ? null
                : NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowSoftwareUpdate': ?allowSoftwareUpdate,
      'configurationType': configurationType,
      'deploymentValues': ?deploymentValues,
      'networkFunctionDefinitionGroupName': ?networkFunctionDefinitionGroupName,
      'networkFunctionDefinitionOfferingLocation':
          ?networkFunctionDefinitionOfferingLocation,
      'networkFunctionDefinitionVersion': ?networkFunctionDefinitionVersion,
      'networkFunctionDefinitionVersionResourceReference':
          ?networkFunctionDefinitionVersionResourceReference,
      'nfviId': ?nfviId,
      'nfviType': ?nfviType,
      'publisherName': ?publisherName,
      'publisherScope': ?publisherScope,
      'roleOverrideValues': ?roleOverrideValues,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowSoftwareUpdate: pulumi.decodeOptionalInput(
        map['allowSoftwareUpdate'],
        pulumi.decodeBool,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      deploymentValues: pulumi.decodeOptionalInput(
        map['deploymentValues'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionGroupName: pulumi.decodeOptionalInput(
        map['networkFunctionDefinitionGroupName'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionOfferingLocation: pulumi.decodeOptionalInput(
        map['networkFunctionDefinitionOfferingLocation'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionVersion: pulumi.decodeOptionalInput(
        map['networkFunctionDefinitionVersion'],
        pulumi.decodeString,
      ),
      networkFunctionDefinitionVersionResourceReference: pulumi
          .decodeOptionalInput(
            map['networkFunctionDefinitionVersionResourceReference'],
            (value) => value,
          ),
      nfviId: pulumi.decodeOptionalInput(map['nfviId'], pulumi.decodeString),
      nfviType: pulumi.decodeOptionalInput(map['nfviType'], (value) => value),
      publisherName: pulumi.decodeOptionalInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      publisherScope: pulumi.decodeOptionalInput(
        map['publisherScope'],
        (value) => value,
      ),
      roleOverrideValues: pulumi.decodeOptionalInput(
        map['roleOverrideValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}

/// Typed variants selected by the 'idType' wire property.
sealed class NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion
    item =>
      item,
    OpenDeploymentResourceReference item =>
      NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnionAsOpenDeploymentResourceReference(
        item,
      ),
    SecretDeploymentResourceReference item =>
      NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnionAsSecretDeploymentResourceReference(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['idType']) {
    'Open' =>
      NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnionAsOpenDeploymentResourceReference(
        OpenDeploymentResourceReference.fromMap(map),
      ),
    'Secret' =>
      NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnionAsSecretDeploymentResourceReference(
        SecretDeploymentResourceReference.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion discriminator',
    ),
  };
}

final class const NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnionAsOpenDeploymentResourceReference(
  final OpenDeploymentResourceReference value,
) extends
    NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Open', ...value.toMap()};
}

final class const NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnionAsSecretDeploymentResourceReference(
  final SecretDeploymentResourceReference value,
) extends
    NetworkFunctionValueWithoutSecretsNetworkFunctionDefinitionVersionResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Secret', ...value.toMap()};
}
