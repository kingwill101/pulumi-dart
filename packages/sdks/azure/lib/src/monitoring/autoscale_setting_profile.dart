// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_setting_profile_capacity.dart';
import 'autoscale_setting_profile_fixed_date.dart';
import 'autoscale_setting_profile_recurrence.dart';
import 'autoscale_setting_profile_rule.dart';

class const AutoscaleSettingProfile({
  /// A `capacity` block as defined below.
  required final pulumi.Input<AutoscaleSettingProfileCapacity> capacity,

  /// A `fixedDate` block as defined below. This cannot be specified if a `recurrence` block is specified.
  final pulumi.Input<AutoscaleSettingProfileFixedDate?>? fixedDate,

  /// Specifies the name of the profile.
  required final pulumi.Input<String> name,

  /// A `recurrence` block as defined below. This cannot be specified if a `fixedDate` block is specified.
  final pulumi.Input<AutoscaleSettingProfileRecurrence?>? recurrence,

  /// One or more (up to 10) `rule` blocks as defined below.
  final pulumi.Input<List<AutoscaleSettingProfileRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          pulumi.Input.mapInputValue<
            AutoscaleSettingProfileCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'fixedDate':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleSettingProfileFixedDate,
            Map<String, dynamic>
          >(fixedDate, (value) => value.toMap()),
      'name': name,
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleSettingProfileRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<AutoscaleSettingProfileRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  AutoscaleSettingProfileRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeObjectInput(
        map['capacity'],
        AutoscaleSettingProfileCapacity.fromMap,
      ),
      fixedDate: pulumi.decodeOptionalObjectInput(
        map['fixedDate'],
        AutoscaleSettingProfileFixedDate.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        AutoscaleSettingProfileRecurrence.fromMap,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, AutoscaleSettingProfileRule.fromMap),
      ),
    );
  }
}
