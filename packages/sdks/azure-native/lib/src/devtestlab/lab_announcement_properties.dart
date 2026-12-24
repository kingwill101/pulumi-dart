// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a lab's announcement banner
class const LabAnnouncementProperties({
  /// Is the lab announcement active/enabled at this time?
  final pulumi.Input<dynamic>? enabled,

  /// The time at which the announcement expires (null for never)
  final pulumi.Input<String?>? expirationDate,

  /// Has this announcement expired?
  final pulumi.Input<bool?>? expired,

  /// The markdown text (if any) that this lab displays in the UI. If left empty/null, nothing will be shown.
  final pulumi.Input<String?>? markdown,

  /// The plain text title for the lab announcement
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'expirationDate': ?expirationDate,
      'expired': ?expired,
      'markdown': ?markdown,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], (value) => value),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      expired: pulumi.decodeOptionalInput(map['expired'], pulumi.decodeBool),
      markdown: pulumi.decodeOptionalInput(
        map['markdown'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
