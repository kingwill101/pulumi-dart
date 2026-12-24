// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_all_setting.dart';
import 'environment_setting.dart';

/// Input properties used for looking up and filtering Environment resources.
class const EnvironmentState({
  /// List of all option settings configured in this Environment. These
  /// are a combination of default settings and their overrides from `setting` in
  /// the configuration.
  final pulumi.Input<List<EnvironmentAllSetting>?>? allSettings,

  /// Name of the application that contains the version
  /// to be deployed
  final pulumi.Input<dynamic>? application,
  final pulumi.Input<String?>? arn,

  /// The Auto Scaling groups used by this Environment.
  final pulumi.Input<List<String>?>? autoscalingGroups,

  /// Fully qualified DNS name for this Environment.
  final pulumi.Input<String?>? cname,

  /// Prefix to use for the fully qualified DNS name of
  /// the Environment.
  final pulumi.Input<String?>? cnamePrefix,

  /// Short description of the Environment
  final pulumi.Input<String?>? description,

  /// The URL to the Load Balancer for this Environment
  final pulumi.Input<String?>? endpointUrl,

  /// Instances used by this Environment.
  final pulumi.Input<List<String>?>? instances,

  /// Launch configurations in use by this Environment.
  final pulumi.Input<List<String>?>? launchConfigurations,

  /// Elastic load balancers in use by this Environment.
  final pulumi.Input<List<String>?>? loadBalancers,

  /// A unique name for this Environment. This name is used
  /// in the application URL
  final pulumi.Input<String?>? name,

  /// The [ARN](https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html) of the Elastic Beanstalk [Platform](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-beanstalk-environment.html#cfn-beanstalk-environment-platformarn)
  /// to use in deployment
  final pulumi.Input<String?>? platformArn,

  /// The time between polling the AWS API to
  /// check if changes have been applied. Use this to adjust the rate of API calls
  /// for any `create` or `update` action. Minimum `10s`, maximum `180s`. Omit this to
  /// use the default behavior, which is an exponential backoff
  final pulumi.Input<String?>? pollInterval,

  /// SQS queues in use by this Environment.
  final pulumi.Input<List<String>?>? queues,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Option settings to configure the new Environment. These
  /// override specific values that are set as defaults. The format is detailed
  /// below in Option Settings
  final pulumi.Input<List<EnvironmentSetting>?>? settings,

  /// A solution stack to base your environment
  /// off of. Example stacks can be found in the [Amazon API documentation](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/concepts.platforms.html)
  final pulumi.Input<String?>? solutionStackName,

  /// A set of tags to apply to the Environment. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The name of the Elastic Beanstalk Configuration
  /// template to use in deployment
  final pulumi.Input<String?>? templateName,

  /// Elastic Beanstalk Environment tier. Valid values are `Worker`
  /// or `WebServer`. If tier is left blank `WebServer` will be used.
  final pulumi.Input<String?>? tier,

  /// Auto Scaling triggers in use by this Environment.
  final pulumi.Input<List<String>?>? triggers,

  /// The name of the Elastic Beanstalk Application Version
  /// to use in deployment.
  final pulumi.Input<dynamic>? version,

  /// The maximum
  /// [duration](https://golang.org/pkg/time/#ParseDuration) that this provider should
  /// wait for an Elastic Beanstalk Environment to be in a ready state before timing
  /// out.
  final pulumi.Input<String?>? waitForReadyTimeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentAllSetting>,
            List<Map<String, dynamic>>
          >(
            allSettings,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentAllSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'application': ?application,
      'arn': ?arn,
      'autoscalingGroups': ?autoscalingGroups,
      'cname': ?cname,
      'cnamePrefix': ?cnamePrefix,
      'description': ?description,
      'endpointUrl': ?endpointUrl,
      'instances': ?instances,
      'launchConfigurations': ?launchConfigurations,
      'loadBalancers': ?loadBalancers,
      'name': ?name,
      'platformArn': ?platformArn,
      'pollInterval': ?pollInterval,
      'queues': ?queues,
      'region': ?region,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'solutionStackName': ?solutionStackName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'templateName': ?templateName,
      'tier': ?tier,
      'triggers': ?triggers,
      'version': ?version,
      'waitForReadyTimeout': ?waitForReadyTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allSettings: pulumi.decodeOptionalInput(
        map['allSettings'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentAllSetting.fromMap),
      ),
      application: pulumi.decodeOptionalInput(
        map['application'],
        (value) => value,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoscalingGroups: pulumi.decodeOptionalInput(
        map['autoscalingGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cname: pulumi.decodeOptionalInput(map['cname'], pulumi.decodeString),
      cnamePrefix: pulumi.decodeOptionalInput(
        map['cnamePrefix'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointUrl: pulumi.decodeOptionalInput(
        map['endpointUrl'],
        pulumi.decodeString,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      launchConfigurations: pulumi.decodeOptionalInput(
        map['launchConfigurations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancers: pulumi.decodeOptionalInput(
        map['loadBalancers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      platformArn: pulumi.decodeOptionalInput(
        map['platformArn'],
        pulumi.decodeString,
      ),
      pollInterval: pulumi.decodeOptionalInput(
        map['pollInterval'],
        pulumi.decodeString,
      ),
      queues: pulumi.decodeOptionalInput(
        map['queues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, EnvironmentSetting.fromMap),
      ),
      solutionStackName: pulumi.decodeOptionalInput(
        map['solutionStackName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateName: pulumi.decodeOptionalInput(
        map['templateName'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      triggers: pulumi.decodeOptionalInput(
        map['triggers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], (value) => value),
      waitForReadyTimeout: pulumi.decodeOptionalInput(
        map['waitForReadyTimeout'],
        pulumi.decodeString,
      ),
    );
  }
}
