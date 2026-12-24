// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'proactive_engagement_emergency_contact.dart';

/// {@template pulumi_shield_proactive_engagement_proactive_engagement_args_doc}
/// The set of arguments for ProactiveEngagement.
/// {@endtemplate}
/// {@macro pulumi_shield_proactive_engagement_proactive_engagement_args_doc}
class const ProactiveEngagementArgs({
  /// One or more emergency contacts. You must provide at least one phone number in the emergency contact list. See `emergencyContacts`.
  required final pulumi.Input<List<ProactiveEngagementEmergencyContact>>
  emergencyContacts,

  /// Boolean value indicating if Proactive Engagement should be enabled or not.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'emergencyContacts':
          pulumi.Input.mapInputValue<
            List<ProactiveEngagementEmergencyContact>,
            List<Map<String, dynamic>>
          >(
            emergencyContacts,
            (value) =>
                pulumi.Input.encodeList<
                  ProactiveEngagementEmergencyContact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      emergencyContacts: pulumi.decodeInput(
        map['emergencyContacts'],
        (value) => pulumi.decodeObjectList(
          value,
          ProactiveEngagementEmergencyContact.fromMap,
        ),
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
