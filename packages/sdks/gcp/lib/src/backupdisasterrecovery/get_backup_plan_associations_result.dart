// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backup_plan_associations_association.dart';

/// Result data returned by getBackupPlanAssociations.
class const GetBackupPlanAssociationsResult({
  /// A list of the backup plan associations found.
  final List<GetBackupPlanAssociationsAssociation>? associations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The ID of the project in which the resource belongs.
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associations': ?switch (associations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackupPlanAssociationsAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associations: pulumi.decodeOptional(
        map['associations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackupPlanAssociationsAssociation.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
