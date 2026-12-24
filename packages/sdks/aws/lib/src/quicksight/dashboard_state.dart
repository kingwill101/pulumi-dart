// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_dashboard_publish_options.dart';
import 'dashboard_parameters.dart';
import 'dashboard_permission.dart';
import 'dashboard_source_entity.dart';

/// Input properties used for looking up and filtering Dashboard resources.
class const DashboardState({
  /// ARN of the dashboard.
  final pulumi.Input<String?>? arn,

  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Time that the dashboard was created.
  final pulumi.Input<String?>? createdTime,

  /// Identifier for the dashboard.
  final pulumi.Input<String?>? dashboardId,

  /// Options for publishing the dashboard. See `dashboardPublishOptions`.
  final pulumi.Input<DashboardDashboardPublishOptions?>?
  dashboardPublishOptions,

  /// Time that the dashboard was last published.
  final pulumi.Input<String?>? lastPublishedTime,

  /// Time that the dashboard was last updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// Display name for the dashboard.
  final pulumi.Input<String?>? name,

  /// Parameters for the creation of the dashboard, which you want to use to override the default settings. A dashboard can have any type of parameters, and some parameters might accept multiple values. See `parameters`.
  final pulumi.Input<DashboardParameters?>? parameters,

  /// Set of resource permissions on the dashboard. Maximum of 64 items. See `permissions`.
  final pulumi.Input<List<DashboardPermission>?>? permissions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Entity that you are using as a source when you create the dashboard (template). Only one of `definition` or `sourceEntity` should be configured. See `sourceEntity`.
  final pulumi.Input<DashboardSourceEntity?>? sourceEntity,

  /// ARN of a template that was used to create this dashboard.
  final pulumi.Input<String?>? sourceEntityArn,

  /// Dashboard creation status.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of the theme that is being used for this dashboard. The theme ARN must exist in the same AWS account where you create the dashboard.
  final pulumi.Input<String?>? themeArn,

  /// Description of the current dashboard version being created/updated.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? versionDescription,

  /// Version number of the dashboard version.
  final pulumi.Input<int?>? versionNumber,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsAccountId': ?awsAccountId,
      'createdTime': ?createdTime,
      'dashboardId': ?dashboardId,
      'dashboardPublishOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptions,
            Map<String, dynamic>
          >(dashboardPublishOptions, (value) => value.toMap()),
      'lastPublishedTime': ?lastPublishedTime,
      'lastUpdatedTime': ?lastUpdatedTime,
      'name': ?name,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardParameters,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            List<DashboardPermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  DashboardPermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'sourceEntity':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardSourceEntity,
            Map<String, dynamic>
          >(sourceEntity, (value) => value.toMap()),
      'sourceEntityArn': ?sourceEntityArn,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'themeArn': ?themeArn,
      'versionDescription': ?versionDescription,
      'versionNumber': ?versionNumber,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      dashboardId: pulumi.decodeOptionalInput(
        map['dashboardId'],
        pulumi.decodeString,
      ),
      dashboardPublishOptions: pulumi.decodeOptionalObjectInput(
        map['dashboardPublishOptions'],
        DashboardDashboardPublishOptions.fromMap,
      ),
      lastPublishedTime: pulumi.decodeOptionalInput(
        map['lastPublishedTime'],
        pulumi.decodeString,
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        DashboardParameters.fromMap,
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(value, DashboardPermission.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceEntity: pulumi.decodeOptionalObjectInput(
        map['sourceEntity'],
        DashboardSourceEntity.fromMap,
      ),
      sourceEntityArn: pulumi.decodeOptionalInput(
        map['sourceEntityArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeArn: pulumi.decodeOptionalInput(
        map['themeArn'],
        pulumi.decodeString,
      ),
      versionDescription: pulumi.decodeOptionalInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
      versionNumber: pulumi.decodeOptionalInput(
        map['versionNumber'],
        pulumi.decodeInt,
      ),
    );
  }
}
