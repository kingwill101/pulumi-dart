// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getHistory.
class const GetHistoryResult({
  /// A short human-readable (plain text) name to display in the UI. Maximum of 100 characters. - In response: present if set during create. - In create request: optional
  final String? displayName,

  /// A unique identifier within a project for this History. Returns INVALID_ARGUMENT if this field is set or overwritten by the caller. - In response always set - In create request: never set
  final String? historyId,

  /// A name to uniquely identify a history within a project. Maximum of 200 characters. - In response always set - In create request: always set
  final String? name,

  /// The platform of the test history. - In response: always set. Returns the platform of the last execution if unknown.
  final String? testPlatform,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'historyId': ?historyId,
      'name': ?name,
      'testPlatform': ?testPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      historyId: pulumi.decodeOptional(map['historyId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      testPlatform: pulumi.decodeOptional(
        map['testPlatform'],
        pulumi.decodeString,
      ),
    );
  }
}
