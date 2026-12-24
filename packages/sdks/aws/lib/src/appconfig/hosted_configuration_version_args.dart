// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfig_hosted_configuration_version_hosted_configuration_version_args_doc}
/// The set of arguments for HostedConfigurationVersion.
/// {@endtemplate}
/// {@macro pulumi_appconfig_hosted_configuration_version_hosted_configuration_version_args_doc}
class const HostedConfigurationVersionArgs({
  /// Application ID.
  required final pulumi.Input<String> applicationId,

  /// Configuration profile ID.
  required final pulumi.Input<String> configurationProfileId,

  /// Content of the configuration or the configuration data.
  required final pulumi.Input<String> content,

  /// Standard MIME type describing the format of the configuration content. For more information, see [Content-Type](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.17).
  required final pulumi.Input<String> contentType,

  /// Description of the configuration.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// User-defined label for the AppConfig hosted configuration version. This value must contain at least one non-numeric character.
  final pulumi.Input<String?>? versionLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'configurationProfileId': configurationProfileId,
      'content': content,
      'contentType': contentType,
      'description': ?description,
      'region': ?region,
      'versionLabel': ?versionLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      configurationProfileId: pulumi.decodeInput(
        map['configurationProfileId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      versionLabel: pulumi.decodeOptionalInput(
        map['versionLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
