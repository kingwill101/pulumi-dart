// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SystemDataResponse({
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? createdBy,
  final pulumi.Input<String?>? createdByType,
  final pulumi.Input<String?>? lastModifiedAt,
  final pulumi.Input<String?>? lastModifiedBy,
  final pulumi.Input<String?>? lastModifiedByType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'createdByType': ?createdByType,
      'lastModifiedAt': ?lastModifiedAt,
      'lastModifiedBy': ?lastModifiedBy,
      'lastModifiedByType': ?lastModifiedByType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      createdByType: pulumi.decodeOptionalInput(
        map['createdByType'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      lastModifiedBy: pulumi.decodeOptionalInput(
        map['lastModifiedBy'],
        pulumi.decodeString,
      ),
      lastModifiedByType: pulumi.decodeOptionalInput(
        map['lastModifiedByType'],
        pulumi.decodeString,
      ),
    );
  }
}
