// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataBaseMigrationAssessmentResponseDatabaseAssessments({
  final pulumi.Input<String?>? appliesToMigrationTargetPlatform,
  final pulumi.Input<String?>? featureId,
  final pulumi.Input<String?>? issueCategory,
  final pulumi.Input<String?>? moreInformation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appliesToMigrationTargetPlatform': ?appliesToMigrationTargetPlatform,
      'featureId': ?featureId,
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
