// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'option_setting_response.dart';
import 'tag_response.dart';
import 'tier_response.dart';

/// Definition of awsElasticBeanstalkEnvironment
class const AwsElasticBeanstalkEnvironmentPropertiesResponse({
  /// The name of the application that is associated with this environment.
  final pulumi.Input<String?>? applicationName,

  /// If specified, the environment attempts to use this value as the prefix for the CNAME in your Elastic Beanstalk environment URL. If not specified, the CNAME is generated automatically by appending a random alphanumeric string to the environment name.
  final pulumi.Input<String?>? cnamePrefix,

  /// Your description for this environment.
  final pulumi.Input<String?>? description,

  /// Property endpointURL
  final pulumi.Input<String?>? endpointURL,

  /// A unique name for the environment.
  final pulumi.Input<String?>? environmentName,

  /// The Amazon Resource Name (ARN) of an existing IAM role to be used as the environment's operations role.
  final pulumi.Input<String?>? operationsRole,

  /// Key-value pairs defining configuration options for this environment, such as the instance type.
  final pulumi.Input<List<OptionSettingResponse>?>? optionSettings,

  /// The Amazon Resource Name (ARN) of the custom platform to use with the environment.
  final pulumi.Input<String?>? platformArn,

  /// The name of an Elastic Beanstalk solution stack (platform version) to use with the environment.
  final pulumi.Input<String?>? solutionStackName,

  /// Specifies the tags applied to resources in the environment.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The name of the Elastic Beanstalk configuration template to use with the environment.
  final pulumi.Input<String?>? templateName,

  /// Specifies the tier to use in creating this environment. The environment tier that you choose determines whether Elastic Beanstalk provisions resources to support a web application that handles HTTP(S) requests or a web application that handles background-processing tasks.
  final pulumi.Input<TierResponse?>? tier,

  /// The name of the application version to deploy.
  final pulumi.Input<String?>? versionLabel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationName': ?applicationName,
      'cnamePrefix': ?cnamePrefix,
      'description': ?description,
      'endpointURL': ?endpointURL,
      'environmentName': ?environmentName,
      'operationsRole': ?operationsRole,
      'optionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<OptionSettingResponse>,
            List<Map<String, dynamic>>
          >(
            optionSettings,
            (value) =>
                pulumi.Input.encodeList<
                  OptionSettingResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformArn': ?platformArn,
      'solutionStackName': ?solutionStackName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'templateName': ?templateName,
      'tier':
          ?pulumi.Input.mapOptionalInputValue<
            TierResponse,
            Map<String, dynamic>
          >(tier, (value) => value.toMap()),
      'versionLabel': ?versionLabel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationName: pulumi.decodeOptionalInput(
        map['applicationName'],
        pulumi.decodeString,
      ),
      cnamePrefix: pulumi.decodeOptionalInput(
        map['cnamePrefix'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointURL: pulumi.decodeOptionalInput(
        map['endpointURL'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      operationsRole: pulumi.decodeOptionalInput(
        map['operationsRole'],
        pulumi.decodeString,
      ),
      optionSettings: pulumi.decodeOptionalInput(
        map['optionSettings'],
        (value) =>
            pulumi.decodeObjectList(value, OptionSettingResponse.fromMap),
      ),
      platformArn: pulumi.decodeOptionalInput(
        map['platformArn'],
        pulumi.decodeString,
      ),
      solutionStackName: pulumi.decodeOptionalInput(
        map['solutionStackName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeOptionalObjectInput(map['tier'], TierResponse.fromMap),
      versionLabel: pulumi.decodeOptionalInput(
        map['versionLabel'],
        pulumi.decodeString,
      ),
    );
  }
}
