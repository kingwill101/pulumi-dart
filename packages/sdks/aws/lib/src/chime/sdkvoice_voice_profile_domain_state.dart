// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sdkvoice_voice_profile_domain_server_side_encryption_configuration.dart';

/// Input properties used for looking up and filtering SdkvoiceVoiceProfileDomain resources.
class const SdkvoiceVoiceProfileDomainState({
  /// ARN of the Voice Profile Domain.
  final pulumi.Input<String?>? arn,

  /// Description of Voice Profile Domain.
  final pulumi.Input<String?>? description,

  /// Name of Voice Profile Domain.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration for server side encryption.
  final pulumi.Input<
    SdkvoiceVoiceProfileDomainServerSideEncryptionConfiguration?
  >?
  serverSideEncryptionConfiguration,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'name': ?name,
      'region': ?region,
      'serverSideEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SdkvoiceVoiceProfileDomainServerSideEncryptionConfiguration,
            Map<String, dynamic>
          >(serverSideEncryptionConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serverSideEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryptionConfiguration'],
        SdkvoiceVoiceProfileDomainServerSideEncryptionConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
