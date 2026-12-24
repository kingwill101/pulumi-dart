// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationAssessmentResponseImpactedObjects({
  final pulumi.Input<String?>? impactDetail,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'impactDetail': ?impactDetail,
      'name': ?name,
      'objectType': ?objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      impactDetail: pulumi.decodeOptionalInput(
        map['impactDetail'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectType: pulumi.decodeOptionalInput(
        map['objectType'],
        pulumi.decodeString,
      ),
    );
  }
}
