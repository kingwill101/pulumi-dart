// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_approval_configuration.dart';
import 'registry_auto_detection_configuration.dart';
import 'registry_discovery_configuration.dart';
import 'registry_encryption_configuration.dart';
import 'registry_timeouts.dart';

/// {@template pulumi_agentregistry_registry_registry_args_doc}
/// The set of arguments for Registry.
/// {@endtemplate}
/// {@macro pulumi_agentregistry_registry_registry_args_doc}
class const RegistryArgs({
  /// Approval configuration for registry records. See below.
  final pulumi.Input<RegistryApprovalConfiguration?>? approvalConfiguration,

  /// Auto-detection configuration for the registry. When provided, the registry is automatically populated with resources discovered according to the configuration. See below.
  final pulumi.Input<RegistryAutoDetectionConfiguration?>?
  autoDetectionConfiguration,

  /// Description of the registry. Maximum length of 4096 characters.
  final pulumi.Input<String?>? description,

  /// Discovery configuration for the registry. See below.
  required final pulumi.Input<RegistryDiscoveryConfiguration>
  discoveryConfiguration,

  /// Server-side encryption configuration for the registry. See below.
  final pulumi.Input<RegistryEncryptionConfiguration?>? encryptionConfiguration,

  /// Name of the registry. Must start with a letter or digit. Valid characters are a-z, A-Z, 0-9, _ (underscore), - (hyphen), . (dot), and / (forward slash). The name can have up to 64 characters.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<RegistryTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'approvalConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryApprovalConfiguration,
            Map<String, dynamic>
          >(approvalConfiguration, (value) => value.toMap()),
      'autoDetectionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryAutoDetectionConfiguration,
            Map<String, dynamic>
          >(autoDetectionConfiguration, (value) => value.toMap()),
      'description': ?description,
      'discoveryConfiguration':
          pulumi.Input.mapInputValue<
            RegistryDiscoveryConfiguration,
            Map<String, dynamic>
          >(discoveryConfiguration, (value) => value.toMap()),
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      approvalConfiguration: pulumi.decodeOptionalObjectInput(
        map['approvalConfiguration'],
        RegistryApprovalConfiguration.fromMap,
      ),
      autoDetectionConfiguration: pulumi.decodeOptionalObjectInput(
        map['autoDetectionConfiguration'],
        RegistryAutoDetectionConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoveryConfiguration: pulumi.decodeObjectInput(
        map['discoveryConfiguration'],
        RegistryDiscoveryConfiguration.fromMap,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        RegistryEncryptionConfiguration.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        RegistryTimeouts.fromMap,
      ),
    );
  }
}
