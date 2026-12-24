// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_attachments_configuration.dart';
import 'application_encryption_configuration.dart';
import 'application_timeouts.dart';

/// Input properties used for looking up and filtering Application resources.
class const ApplicationState({
  /// ARN of the Q Business application.
  final pulumi.Input<String?>? arn,

  /// Information about whether file upload functionality is activated or deactivated for your end user. See `attachmentsConfiguration` below.
  final pulumi.Input<ApplicationAttachmentsConfiguration?>?
  attachmentsConfiguration,

  /// Description of the Amazon Q application.
  final pulumi.Input<String?>? description,

  /// Name of the Amazon Q application.
  final pulumi.Input<String?>? displayName,

  /// Information about encryption configuration. See `encryptionConfiguration` below.
  final pulumi.Input<ApplicationEncryptionConfiguration?>?
  encryptionConfiguration,

  /// ARN of an IAM role with permissions to access your Amazon CloudWatch logs and metrics.
  final pulumi.Input<String?>? iamServiceRoleArn,

  /// ARN of the AWS IAM Identity Center application attached to your Amazon Q Business application.
  final pulumi.Input<String?>? identityCenterApplicationArn,

  /// ARN of the IAM Identity Center instance you are either creating for — or connecting to — your Amazon Q Business application.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? identityCenterInstanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<ApplicationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'attachmentsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationAttachmentsConfiguration,
            Map<String, dynamic>
          >(attachmentsConfiguration, (value) => value.toMap()),
      'description': ?description,
      'displayName': ?displayName,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'iamServiceRoleArn': ?iamServiceRoleArn,
      'identityCenterApplicationArn': ?identityCenterApplicationArn,
      'identityCenterInstanceArn': ?identityCenterInstanceArn,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      attachmentsConfiguration: pulumi.decodeOptionalObjectInput(
        map['attachmentsConfiguration'],
        ApplicationAttachmentsConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        ApplicationEncryptionConfiguration.fromMap,
      ),
      iamServiceRoleArn: pulumi.decodeOptionalInput(
        map['iamServiceRoleArn'],
        pulumi.decodeString,
      ),
      identityCenterApplicationArn: pulumi.decodeOptionalInput(
        map['identityCenterApplicationArn'],
        pulumi.decodeString,
      ),
      identityCenterInstanceArn: pulumi.decodeOptionalInput(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ApplicationTimeouts.fromMap,
      ),
    );
  }
}
