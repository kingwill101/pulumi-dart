// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_setting_notification.dart';
import 'autoscale_setting_predictive.dart';
import 'autoscale_setting_profile.dart';

/// {@template pulumi_monitoring_autoscale_setting_autoscale_setting_args_doc}
/// The set of arguments for AutoscaleSetting.
/// {@endtemplate}
/// {@macro pulumi_monitoring_autoscale_setting_autoscale_setting_args_doc}
class const AutoscaleSettingArgs({
  /// Specifies whether automatic scaling is enabled for the target resource. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the supported Azure location where the AutoScale Setting should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the AutoScale Setting. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies a `notification` block as defined below.
  final pulumi.Input<AutoscaleSettingNotification?>? notification,

  /// A `predictive` block as defined below.
  final pulumi.Input<AutoscaleSettingPredictive?>? predictive,

  /// Specifies one or more (up to 20) `profile` blocks as defined below.
  required final pulumi.Input<List<AutoscaleSettingProfile>> profiles,

  /// The name of the Resource Group in the AutoScale Setting should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the resource ID of the resource that the autoscale setting should be added to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> targetResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'location': ?location,
      'name': ?name,
      'notification':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleSettingNotification,
            Map<String, dynamic>
          >(notification, (value) => value.toMap()),
      'predictive':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleSettingPredictive,
            Map<String, dynamic>
          >(predictive, (value) => value.toMap()),
      'profiles':
          pulumi.Input.mapInputValue<
            List<AutoscaleSettingProfile>,
            List<Map<String, dynamic>>
          >(
            profiles,
            (value) =>
                pulumi.Input.encodeList<
                  AutoscaleSettingProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'targetResourceId': targetResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notification: pulumi.decodeOptionalObjectInput(
        map['notification'],
        AutoscaleSettingNotification.fromMap,
      ),
      predictive: pulumi.decodeOptionalObjectInput(
        map['predictive'],
        AutoscaleSettingPredictive.fromMap,
      ),
      profiles: pulumi.decodeInput(
        map['profiles'],
        (value) =>
            pulumi.decodeObjectList(value, AutoscaleSettingProfile.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetResourceId: pulumi.decodeInput(
        map['targetResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
