// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdkvoice_voice_profile_domain_server_side_encryption_configuration.dart';

/// {@template pulumi_chime_sdkvoice_voice_profile_domain_sdkvoice_voice_profile_domain_args_doc}
/// The set of arguments for SdkvoiceVoiceProfileDomain.
/// {@endtemplate}
/// {@macro pulumi_chime_sdkvoice_voice_profile_domain_sdkvoice_voice_profile_domain_args_doc}
class const SdkvoiceVoiceProfileDomainArgs({
  /// Description of Voice Profile Domain.
  final pulumi.Input<String?>? description,

  /// Name of Voice Profile Domain.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for server side encryption.
  required final pulumi.Input<
    SdkvoiceVoiceProfileDomainServerSideEncryptionConfiguration
  >
  serverSideEncryptionConfiguration,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'serverSideEncryptionConfiguration':
          pulumi.Input.mapInputValue<
            SdkvoiceVoiceProfileDomainServerSideEncryptionConfiguration,
            Map<String, dynamic>
          >(serverSideEncryptionConfiguration, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverSideEncryptionConfiguration: pulumi.decodeObjectInput(
        map['serverSideEncryptionConfiguration'],
        SdkvoiceVoiceProfileDomainServerSideEncryptionConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
