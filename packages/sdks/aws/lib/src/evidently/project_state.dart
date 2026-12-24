// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_data_delivery.dart';

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// The number of ongoing experiments currently in the project.
  final pulumi.Input<int?>? activeExperimentCount,

  /// The number of ongoing launches currently in the project.
  final pulumi.Input<int?>? activeLaunchCount,

  /// The ARN of the project.
  final pulumi.Input<String?>? arn,

  /// The date and time that the project is created.
  final pulumi.Input<String?>? createdTime,

  /// A block that contains information about where Evidently is to store evaluation events for longer term storage, if you choose to do so. If you choose not to store these events, Evidently deletes them after using them to produce metrics and other experiment results that you can view. See below.
  final pulumi.Input<ProjectDataDelivery?>? dataDelivery,

  /// Specifies the description of the project.
  final pulumi.Input<String?>? description,

  /// The number of experiments currently in the project. This includes all experiments that have been created and not deleted, whether they are ongoing or not.
  final pulumi.Input<int?>? experimentCount,

  /// The number of features currently in the project.
  final pulumi.Input<int?>? featureCount,

  /// The date and time that the project was most recently updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// The number of launches currently in the project. This includes all launches that have been created and not deleted, whether they are ongoing or not.
  final pulumi.Input<int?>? launchCount,

  /// A name for the project.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The current state of the project. Valid values are `AVAILABLE` and `UPDATING`.
  final pulumi.Input<String?>? status,

  /// Tags to apply to the project. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeExperimentCount': ?activeExperimentCount,
      'activeLaunchCount': ?activeLaunchCount,
      'arn': ?arn,
      'createdTime': ?createdTime,
      'dataDelivery':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectDataDelivery,
            Map<String, dynamic>
          >(dataDelivery, (value) => value.toMap()),
      'description': ?description,
      'experimentCount': ?experimentCount,
      'featureCount': ?featureCount,
      'lastUpdatedTime': ?lastUpdatedTime,
      'launchCount': ?launchCount,
      'name': ?name,
      'region': ?region,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeExperimentCount: pulumi.decodeOptionalInput(
        map['activeExperimentCount'],
        pulumi.decodeInt,
      ),
      activeLaunchCount: pulumi.decodeOptionalInput(
        map['activeLaunchCount'],
        pulumi.decodeInt,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      dataDelivery: pulumi.decodeOptionalObjectInput(
        map['dataDelivery'],
        ProjectDataDelivery.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      experimentCount: pulumi.decodeOptionalInput(
        map['experimentCount'],
        pulumi.decodeInt,
      ),
      featureCount: pulumi.decodeOptionalInput(
        map['featureCount'],
        pulumi.decodeInt,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      launchCount: pulumi.decodeOptionalInput(
        map['launchCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
