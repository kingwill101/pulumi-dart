// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a lab's announcement banner
class const LabAnnouncementPropertiesResponse({
  /// Is the lab announcement active/enabled at this time?
  final pulumi.Input<String?>? enabled,

  /// The time at which the announcement expires (null for never)
  final pulumi.Input<String?>? expirationDate,

  /// Has this announcement expired?
  final pulumi.Input<bool?>? expired,

  /// The markdown text (if any) that this lab displays in the UI. If left empty/null, nothing will be shown.
  final pulumi.Input<String?>? markdown,

  /// The provisioning status of the resource.
  required final pulumi.Input<String> provisioningState,

  /// The plain text title for the lab announcement
  final pulumi.Input<String?>? title,

  /// The unique immutable identifier of a resource (Guid).
  required final pulumi.Input<String> uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'expirationDate': ?expirationDate,
      'expired': ?expired,
      'markdown': ?markdown,
      'provisioningState': provisioningState,
      'title': ?title,
      'uniqueIdentifier': uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeString),
      expirationDate: pulumi.decodeOptionalInput(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      expired: pulumi.decodeOptionalInput(map['expired'], pulumi.decodeBool),
      markdown: pulumi.decodeOptionalInput(
        map['markdown'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
      uniqueIdentifier: pulumi.decodeInput(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
