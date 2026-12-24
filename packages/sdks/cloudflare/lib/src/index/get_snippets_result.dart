// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSnippets.
class const GetSnippetsResult({
  /// The timestamp of when the snippet was created.
  final String? createdOn,

  /// The timestamp of when the snippet was last modified.
  final String? modifiedOn,

  /// The identifying name of the snippet.
  final String? snippetName,

  /// The unique ID of the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'modifiedOn': ?modifiedOn,
      'snippetName': ?snippetName,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      snippetName: pulumi.decodeOptional(
        map['snippetName'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
