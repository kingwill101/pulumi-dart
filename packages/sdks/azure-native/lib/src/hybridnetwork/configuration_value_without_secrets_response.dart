import 'package:pulumi/pulumi.dart' as pulumi;

import 'open_deployment_resource_reference_response.dart';
import 'secret_deployment_resource_reference_response.dart';

/// The ConfigurationValue with no secrets.
class const ConfigurationValueWithoutSecretsResponse({
  /// The configuration group schema name.
  required final pulumi.Input<String> configurationGroupSchemaName,

  /// The location of the configuration group schema offering.
  required final pulumi.Input<String> configurationGroupSchemaOfferingLocation,

  /// The configuration group schema resource reference.
  final pulumi.Input<dynamic>? configurationGroupSchemaResourceReference,

  /// The secret type which indicates if secret or not.
  /// Expected value is 'Open'.
  required final pulumi.Input<String> configurationType,

  /// Name and value pairs that define the configuration value. It can be a well formed escaped JSON string.
  final pulumi.Input<String?>? configurationValue,

  /// The provisioning state of the site resource.
  required final pulumi.Input<String> provisioningState,

  /// The publisher name for the configuration group schema.
  required final pulumi.Input<String> publisherName,

  /// The scope of the publisher.
  required final pulumi.Input<String> publisherScope,
}) {
  /// Typed view of [configurationGroupSchemaResourceReference].
  pulumi.Output<
    ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion?
  >?
  get configurationGroupSchemaResourceReferenceValue =>
      switch (configurationGroupSchemaResourceReference) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<
            ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion?
          >(
            input,
            (value) => value == null
                ? null
                : ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion.fromValue(
                    value,
                  ),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaName': configurationGroupSchemaName,
      'configurationGroupSchemaOfferingLocation':
          configurationGroupSchemaOfferingLocation,
      'configurationGroupSchemaResourceReference':
          ?configurationGroupSchemaResourceReference,
      'configurationType': configurationType,
      'configurationValue': ?configurationValue,
      'provisioningState': provisioningState,
      'publisherName': publisherName,
      'publisherScope': publisherScope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupSchemaName: pulumi.decodeInput(
        map['configurationGroupSchemaName'],
        pulumi.decodeString,
      ),
      configurationGroupSchemaOfferingLocation: pulumi.decodeInput(
        map['configurationGroupSchemaOfferingLocation'],
        pulumi.decodeString,
      ),
      configurationGroupSchemaResourceReference: pulumi.decodeOptionalInput(
        map['configurationGroupSchemaResourceReference'],
        (value) => value,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      configurationValue: pulumi.decodeOptionalInput(
        map['configurationValue'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publisherName: pulumi.decodeInput(
        map['publisherName'],
        pulumi.decodeString,
      ),
      publisherScope: pulumi.decodeInput(
        map['publisherScope'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'idType' wire property.
sealed class ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion
    item =>
      item,
    OpenDeploymentResourceReferenceResponse item =>
      ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReferenceResponse(
        item,
      ),
    SecretDeploymentResourceReferenceResponse item =>
      ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReferenceResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['idType']) {
    'Open' =>
      ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReferenceResponse(
        OpenDeploymentResourceReferenceResponse.fromMap(map),
      ),
    'Secret' =>
      ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReferenceResponse(
        SecretDeploymentResourceReferenceResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion discriminator',
    ),
  };
}

final class const ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnionAsOpenDeploymentResourceReferenceResponse(
  final OpenDeploymentResourceReferenceResponse value,
) extends
    ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Open', ...value.toMap()};
}

final class const ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnionAsSecretDeploymentResourceReferenceResponse(
  final SecretDeploymentResourceReferenceResponse value,
) extends
    ConfigurationValueWithoutSecretsResponseConfigurationGroupSchemaResourceReferenceUnion {
  @override
  Map<String, dynamic> toMap() => {'idType': 'Secret', ...value.toMap()};
}
