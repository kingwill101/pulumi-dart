// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dashboard_dashboard_publish_options.dart';
import 'dashboard_parameters.dart';
import 'dashboard_permission.dart';
import 'dashboard_source_entity.dart';

/// {@template pulumi_quicksight_dashboard_dashboard_args_doc}
/// The set of arguments for Dashboard.
/// {@endtemplate}
/// {@macro pulumi_quicksight_dashboard_dashboard_args_doc}
class const DashboardArgs({
  /// AWS account ID. Defaults to automatically determined account ID of the Terraform AWS provider.
  final pulumi.Input<String?>? awsAccountId,

  /// Identifier for the dashboard.
  required final pulumi.Input<String> dashboardId,

  /// Options for publishing the dashboard. See `dashboardPublishOptions`.
  final pulumi.Input<DashboardDashboardPublishOptions?>?
  dashboardPublishOptions,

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

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ARN of the theme that is being used for this dashboard. The theme ARN must exist in the same AWS account where you create the dashboard.
  final pulumi.Input<String?>? themeArn,

  /// Description of the current dashboard version being created/updated.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> versionDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'dashboardId': dashboardId,
      'dashboardPublishOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DashboardDashboardPublishOptions,
            Map<String, dynamic>
          >(dashboardPublishOptions, (value) => value.toMap()),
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
      'tags': ?tags,
      'themeArn': ?themeArn,
      'versionDescription': versionDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      dashboardId: pulumi.decodeInput(map['dashboardId'], pulumi.decodeString),
      dashboardPublishOptions: pulumi.decodeOptionalObjectInput(
        map['dashboardPublishOptions'],
        DashboardDashboardPublishOptions.fromMap,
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      themeArn: pulumi.decodeOptionalInput(
        map['themeArn'],
        pulumi.decodeString,
      ),
      versionDescription: pulumi.decodeInput(
        map['versionDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
