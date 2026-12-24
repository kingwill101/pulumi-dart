// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_assessment_response_impacted_objects.dart';

class const MigrationAssessmentResponseServerAssessments({
  final pulumi.Input<String?>? appliesToMigrationTargetPlatform,
  final pulumi.Input<String?>? featureId,
  final pulumi.Input<List<MigrationAssessmentResponseImpactedObjects>?>?
  impactedObjects,
  final pulumi.Input<String?>? issueCategory,
  final pulumi.Input<String?>? moreInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToMigrationTargetPlatform': ?appliesToMigrationTargetPlatform,
      'featureId': ?featureId,
      'impactedObjects':
          ?pulumi.Input.mapOptionalInputValue<
            List<MigrationAssessmentResponseImpactedObjects>,
            List<Map<String, dynamic>>
          >(
            impactedObjects,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationAssessmentResponseImpactedObjects,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'issueCategory': ?issueCategory,
      'moreInformation': ?moreInformation,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appliesToMigrationTargetPlatform: pulumi.decodeOptionalInput(
        map['appliesToMigrationTargetPlatform'],
        pulumi.decodeString,
      ),
      featureId: pulumi.decodeOptionalInput(
        map['featureId'],
        pulumi.decodeString,
      ),
      impactedObjects: pulumi.decodeOptionalInput(
        map['impactedObjects'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrationAssessmentResponseImpactedObjects.fromMap,
        ),
      ),
      issueCategory: pulumi.decodeOptionalInput(
        map['issueCategory'],
        pulumi.decodeString,
      ),
      moreInformation: pulumi.decodeOptionalInput(
        map['moreInformation'],
        pulumi.decodeString,
      ),
    );
  }
}
