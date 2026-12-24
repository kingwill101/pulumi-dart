// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostedConfigurationVersion resources.
class const HostedConfigurationVersionState({
  /// Application ID.
  final pulumi.Input<String?>? applicationId,

  /// ARN of the AppConfig  hosted configuration version.
  final pulumi.Input<String?>? arn,

  /// Configuration profile ID.
  final pulumi.Input<String?>? configurationProfileId,

  /// Content of the configuration or the configuration data.
  final pulumi.Input<String?>? content,

  /// Standard MIME type describing the format of the configuration content. For more information, see [Content-Type](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17).
  final pulumi.Input<String?>? contentType,

  /// Description of the configuration.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// User-defined label for the AppConfig hosted configuration version. This value must contain at least one non-numeric character.
  final pulumi.Input<String?>? versionLabel,

  /// Version number of the hosted configuration.
  final pulumi.Input<int?>? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'arn': ?arn,
      'configurationProfileId': ?configurationProfileId,
      'content': ?content,
      'contentType': ?contentType,
      'description': ?description,
      'region': ?region,
      'versionLabel': ?versionLabel,
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configurationProfileId: pulumi.decodeOptionalInput(
        map['configurationProfileId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeOptionalInput(
        map['contentType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      versionLabel: pulumi.decodeOptionalInput(
        map['versionLabel'],
        pulumi.decodeString,
      ),
      versionNumber: pulumi.decodeOptionalInput(
        map['versionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
