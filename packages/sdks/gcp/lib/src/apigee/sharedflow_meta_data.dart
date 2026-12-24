// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SharedflowMetaData({
  /// Time at which the shared flow was created, in milliseconds since epoch.
  final pulumi.Input<String?>? createdAt,

  /// Time at which the shared flow was most recently modified, in milliseconds since epoch.
  final pulumi.Input<String?>? lastModifiedAt,

  /// The type of entity described
  final pulumi.Input<String?>? subType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'lastModifiedAt': ?lastModifiedAt,
      'subType': ?subType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      subType: pulumi.decodeOptionalInput(map['subType'], pulumi.decodeString),
    );
  }
}
