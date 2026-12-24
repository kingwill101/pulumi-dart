// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contact_channel_delivery_address.dart';

/// Result data returned by getContactChannel.
class const GetContactChannelResult({
  /// Whether the contact channel is activated.
  final String? activationStatus,
  final String? arn,

  /// ARN of the AWS SSM Contact that the contact channel belongs to.
  final String? contactId,

  /// Details used to engage the contact channel.
  final List<GetContactChannelDeliveryAddress>? deliveryAddresses,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the contact channel.
  final String? name,
  final String? region,

  /// Type of the contact channel.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activationStatus': ?activationStatus,
      'arn': ?arn,
      'contactId': ?contactId,
      'deliveryAddresses': ?switch (deliveryAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetContactChannelDeliveryAddress,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activationStatus: pulumi.decodeOptional(
        map['activationStatus'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      contactId: pulumi.decodeOptional(map['contactId'], pulumi.decodeString),
      deliveryAddresses: pulumi.decodeOptional(
        map['deliveryAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContactChannelDeliveryAddress.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
