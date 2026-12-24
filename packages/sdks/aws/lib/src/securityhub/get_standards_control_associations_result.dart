// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_standards_control_associations_standards_control_association.dart';

/// Result data returned by getStandardsControlAssociations.
class const GetStandardsControlAssociationsResult({
  final String? id,
  final String? region,

  /// ID of the security control.
  final String? securityControlId,

  /// A list that provides the status and other details for each security control that applies to each enabled standard.
  /// See `standardsControlAssociations` below.
  final List<GetStandardsControlAssociationsStandardsControlAssociation>?
  standardsControlAssociations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'securityControlId': ?securityControlId,
      'standardsControlAssociations': ?switch (standardsControlAssociations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStandardsControlAssociationsStandardsControlAssociation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      securityControlId: pulumi.decodeOptional(
        map['securityControlId'],
        pulumi.decodeString,
      ),
      standardsControlAssociations: pulumi.decodeOptional(
        map['standardsControlAssociations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStandardsControlAssociationsStandardsControlAssociation.fromMap,
        ),
      ),
    );
  }
}
