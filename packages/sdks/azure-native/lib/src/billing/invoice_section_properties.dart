// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An invoice section.
class const InvoiceSectionProperties({
  /// The name of the invoice section.
  final pulumi.Input<String?>? displayName,

  /// Reason for the specified invoice section status.
  final pulumi.Input<dynamic>? reasonCode,

  /// Identifies the status of an invoice section.
  final pulumi.Input<dynamic>? state,

  /// Dictionary of metadata associated with the resource. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifies the cloud environments that are associated with an invoice section. This is a system managed optional field and gets updated as the invoice section gets associated with accounts in various clouds.
  final pulumi.Input<String?>? targetCloud,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'reasonCode': ?reasonCode,
      'state': ?state,
      'tags': ?tags,
      'targetCloud': ?targetCloud,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      reasonCode: pulumi.decodeOptionalInput(
        map['reasonCode'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetCloud: pulumi.decodeOptionalInput(
        map['targetCloud'],
        pulumi.decodeString,
      ),
    );
  }
}
