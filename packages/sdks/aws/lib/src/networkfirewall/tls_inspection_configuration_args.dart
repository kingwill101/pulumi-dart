// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_inspection_configuration_encryption_configuration.dart';
import 'tls_inspection_configuration_timeouts.dart';
import 'tls_inspection_configuration_tls_inspection_configuration.dart';

/// {@template pulumi_networkfirewall_tls_inspection_configuration_tls_inspection_configuration_args_doc}
/// The set of arguments for TlsInspectionConfiguration.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_tls_inspection_configuration_tls_inspection_configuration_args_doc}
class const TlsInspectionConfigurationArgs({
  /// Description of the TLS inspection configuration.
  final pulumi.Input<String?>? description,

  /// Encryption configuration block. Detailed below.
  final pulumi.Input<List<TlsInspectionConfigurationEncryptionConfiguration>?>?
  encryptionConfigurations,

  /// Descriptive name of the TLS inspection configuration.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<TlsInspectionConfigurationTimeouts?>? timeouts,

  /// TLS inspection configuration block. Detailed below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<
    TlsInspectionConfigurationTlsInspectionConfiguration
  >
  tlsInspectionConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'encryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<TlsInspectionConfigurationEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            encryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  TlsInspectionConfigurationEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TlsInspectionConfigurationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'tlsInspectionConfiguration':
          pulumi.Input.mapInputValue<
            TlsInspectionConfigurationTlsInspectionConfiguration,
            Map<String, dynamic>
          >(tlsInspectionConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfigurations: pulumi.decodeOptionalInput(
        map['encryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          TlsInspectionConfigurationEncryptionConfiguration.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TlsInspectionConfigurationTimeouts.fromMap,
      ),
      tlsInspectionConfiguration: pulumi.decodeObjectInput(
        map['tlsInspectionConfiguration'],
        TlsInspectionConfigurationTlsInspectionConfiguration.fromMap,
      ),
    );
  }
}
