// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The ConfigurationValue with secrets.
class const ConfigurationValueWithSecrets({
  /// The configuration group schema resource reference.
  final pulumi.Input<dynamic>? configurationGroupSchemaResourceReference,

  /// The secret type which indicates if secret or not.
  /// Expected value is 'Secret'.
  required final pulumi.Input<String> configurationType,

  /// Name and value pairs that define the configuration value secrets. It can be a well formed escaped JSON string.
  final pulumi.Input<String?>? secretConfigurationValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configurationGroupSchemaResourceReference':
          ?configurationGroupSchemaResourceReference,
      'configurationType': configurationType,
      'secretConfigurationValue': ?secretConfigurationValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configurationGroupSchemaResourceReference: pulumi.decodeOptionalInput(
        map['configurationGroupSchemaResourceReference'],
        (value) => value,
      ),
      configurationType: pulumi.decodeInput(
        map['configurationType'],
        pulumi.decodeString,
      ),
      secretConfigurationValue: pulumi.decodeOptionalInput(
        map['secretConfigurationValue'],
        pulumi.decodeString,
      ),
    );
  }
}
