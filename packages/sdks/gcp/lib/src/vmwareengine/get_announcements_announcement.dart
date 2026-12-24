// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAnnouncementsAnnouncement({
  /// Code of the announcement. Possible values include: `MAINTENANCE_SCHEDULE_NOT_AVAILABLE`, `MAINTENANCE_SCHEDULE_READY`, `MAINTENANCE_SCHEDULE_LOCKED`, `MAINTENANCE_SCHEDULE_CANCELED`, `MAINTENANCE_INPROGRESS`, `MAINTENANCE_SUCCESSFUL`, `MAINTENANCE_CANCELED`, `MAINTENANCE_PAUSED`, `MAINTENANCE_FAILED`, `IMMUTABLE_MAINTENANCE_SCHEDULE_READY`, `MAINTENANCE_STARTING_SOON`.
  required final pulumi.Input<String> code,

  /// `Additional structured details about this announcement`
  required final pulumi.Input<Map<String, String>> metadata,

  /// The resource name of the specific Announcement to retrieve. If provided, the `announcements` list will contain only this announcement.
  required final pulumi.Input<String> name,

  /// Target Resource Type defines the type of the target for the announcement.
  required final pulumi.Input<String> targetResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'metadata': metadata,
      'name': name,
      'targetResourceType': targetResourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      targetResourceType: pulumi.decodeInput(
        map['targetResourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
