// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_channel_delivery_address.dart';

/// {@template pulumi_ssmcontacts_contact_channel_contact_channel_args_doc}
/// The set of arguments for ContactChannel.
/// {@endtemplate}
/// {@macro pulumi_ssmcontacts_contact_channel_contact_channel_args_doc}
class const ContactChannelArgs({
  /// ARN of the AWS SSM Contact that the contact channel belongs to.
  required final pulumi.Input<String> contactId,

  /// Block that contains contact engagement details. See details below.
  required final pulumi.Input<ContactChannelDeliveryAddress> deliveryAddress,

  /// Name of the contact channel. Must be between 1 and 255 characters, and may contain alphanumerics, underscores (`_`), hyphens (`-`), periods (`.`), and spaces.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Type of the contact channel. One of `SMS`, `VOICE` or `EMAIL`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contactId': contactId,
      'deliveryAddress':
          pulumi.Input.mapInputValue<
            ContactChannelDeliveryAddress,
            Map<String, dynamic>
          >(deliveryAddress, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contactId: pulumi.decodeInput(map['contactId'], pulumi.decodeString),
      deliveryAddress: pulumi.decodeObjectInput(
        map['deliveryAddress'],
        ContactChannelDeliveryAddress.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
