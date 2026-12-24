// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The standard assignment metadata
class const StandardAssignmentMetadataResponse({
  /// Standard assignment Created by object id (GUID)
  required final pulumi.Input<String> createdBy,

  /// Standard assignment creation date
  required final pulumi.Input<String> createdOn,

  /// Standard assignment last updated by object id (GUID)
  required final pulumi.Input<String> lastUpdatedBy,

  /// Standard assignment last update date
  required final pulumi.Input<String> lastUpdatedOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy': createdBy,
      'createdOn': createdOn,
      'lastUpdatedBy': lastUpdatedBy,
      'lastUpdatedOn': lastUpdatedOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      lastUpdatedBy: pulumi.decodeInput(
        map['lastUpdatedBy'],
        pulumi.decodeString,
      ),
      lastUpdatedOn: pulumi.decodeInput(
        map['lastUpdatedOn'],
        pulumi.decodeString,
      ),
    );
  }
}
