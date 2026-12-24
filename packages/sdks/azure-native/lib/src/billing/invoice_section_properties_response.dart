// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An invoice section.
class const InvoiceSectionPropertiesResponse({
  /// The name of the invoice section.
  final pulumi.Input<String?>? displayName,

  /// The provisioning state of the resource during a long-running operation.
  required final pulumi.Input<String> provisioningState,

  /// Reason for the specified invoice section status.
  final pulumi.Input<String?>? reasonCode,

  /// Identifies the status of an invoice section.
  final pulumi.Input<String?>? state,

  /// The system generated unique identifier for an invoice section.
  required final pulumi.Input<String> systemId,

  /// Dictionary of metadata associated with the resource. Maximum key/value length supported of 256 characters. Keys/value should not empty value nor null. Keys can not contain &lt; &gt; % & \ ? /
  final pulumi.Input<Map<String, String>?>? tags,

  /// Identifies the cloud environments that are associated with an invoice section. This is a system managed optional field and gets updated as the invoice section gets associated with accounts in various clouds.
  final pulumi.Input<String?>? targetCloud,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'provisioningState': provisioningState,
      'reasonCode': ?reasonCode,
      'state': ?state,
      'systemId': systemId,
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
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      reasonCode: pulumi.decodeOptionalInput(
        map['reasonCode'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      systemId: pulumi.decodeInput(map['systemId'], pulumi.decodeString),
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
