// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_suppression_list_address_args_doc}
/// The set of arguments for SuppressionListAddress.
/// {@endtemplate}
/// {@macro pulumi_communication_suppression_list_address_args_doc}
class const SuppressionListAddressArgs({
  /// The id of the address in a suppression list.
  final pulumi.Input<String?>? addressId,

  /// The name of the Domains resource.
  required final pulumi.Input<String> domainName,

  /// Email address of the recipient.
  required final pulumi.Input<String> email,

  /// The name of the EmailService resource.
  required final pulumi.Input<String> emailServiceName,

  /// The first name of the email recipient.
  final pulumi.Input<String?>? firstName,

  /// The last name of the email recipient.
  final pulumi.Input<String?>? lastName,

  /// An optional property to provide contextual notes or a description for an address.
  final pulumi.Input<String?>? notes,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the suppression list.
  required final pulumi.Input<String> suppressionListName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressId': ?addressId,
      'domainName': domainName,
      'email': email,
      'emailServiceName': emailServiceName,
      'firstName': ?firstName,
      'lastName': ?lastName,
      'notes': ?notes,
      'resourceGroupName': resourceGroupName,
      'suppressionListName': suppressionListName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressId: pulumi.decodeOptionalInput(
        map['addressId'],
        pulumi.decodeString,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      emailServiceName: pulumi.decodeInput(
        map['emailServiceName'],
        pulumi.decodeString,
      ),
      firstName: pulumi.decodeOptionalInput(
        map['firstName'],
        pulumi.decodeString,
      ),
      lastName: pulumi.decodeOptionalInput(
        map['lastName'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      suppressionListName: pulumi.decodeInput(
        map['suppressionListName'],
        pulumi.decodeString,
      ),
    );
  }
}
