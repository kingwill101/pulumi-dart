// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_announcements_announcement.dart';

/// Result data returned by getAnnouncements.
class const GetAnnouncementsResult({
  /// A list of VMware Engine announcements. Contains one element if `name` is specified in the arguments, otherwise all announcements for the region.
  final List<GetAnnouncementsAnnouncement>? announcements,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The resource name of the announcement.
  final String? name,
  final String? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'announcements': ?switch (announcements) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAnnouncementsAnnouncement,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      announcements: pulumi.decodeOptional(
        map['announcements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAnnouncementsAnnouncement.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
    );
  }
}
