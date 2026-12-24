// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_attachments_configuration.dart';
import 'application_encryption_configuration.dart';
import 'application_timeouts.dart';

/// {@template pulumi_qbusiness_application_application_args_doc}
/// The set of arguments for Application.
/// {@endtemplate}
/// {@macro pulumi_qbusiness_application_application_args_doc}
class const ApplicationArgs({
  /// Information about whether file upload functionality is activated or deactivated for your end user. See `attachmentsConfiguration` below.
  required final pulumi.Input<ApplicationAttachmentsConfiguration>
  attachmentsConfiguration,

  /// Description of the Amazon Q application.
  final pulumi.Input<String?>? description,

  /// Name of the Amazon Q application.
  required final pulumi.Input<String> displayName,

  /// Information about encryption configuration. See `encryptionConfiguration` below.
  final pulumi.Input<ApplicationEncryptionConfiguration?>?
  encryptionConfiguration,

  /// ARN of an IAM role with permissions to access your Amazon CloudWatch logs and metrics.
  required final pulumi.Input<String> iamServiceRoleArn,

  /// ARN of the IAM Identity Center instance you are either creating for — or connecting to — your Amazon Q Business application.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> identityCenterInstanceArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<ApplicationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentsConfiguration':
          pulumi.Input.mapInputValue<
            ApplicationAttachmentsConfiguration,
            Map<String, dynamic>
          >(attachmentsConfiguration, (value) => value.toMap()),
      'description': ?description,
      'displayName': displayName,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'iamServiceRoleArn': iamServiceRoleArn,
      'identityCenterInstanceArn': identityCenterInstanceArn,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentsConfiguration: pulumi.decodeObjectInput(
        map['attachmentsConfiguration'],
        ApplicationAttachmentsConfiguration.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        ApplicationEncryptionConfiguration.fromMap,
      ),
      iamServiceRoleArn: pulumi.decodeInput(
        map['iamServiceRoleArn'],
        pulumi.decodeString,
      ),
      identityCenterInstanceArn: pulumi.decodeInput(
        map['identityCenterInstanceArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        ApplicationTimeouts.fromMap,
      ),
    );
  }
}
