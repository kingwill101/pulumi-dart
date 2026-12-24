// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
