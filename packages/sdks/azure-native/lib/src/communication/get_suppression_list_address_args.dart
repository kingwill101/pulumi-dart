// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_communication_get_suppression_list_address_args_doc}
/// Arguments for getSuppressionListAddress.
/// {@endtemplate}
/// {@macro pulumi_communication_get_suppression_list_address_args_doc}
class const GetSuppressionListAddressArgs({
  /// The id of the address in a suppression list.
  required final pulumi.Input<String> addressId,

  /// The name of the Domains resource.
  required final pulumi.Input<String> domainName,

  /// The name of the EmailService resource.
  required final pulumi.Input<String> emailServiceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the suppression list.
  required final pulumi.Input<String> suppressionListName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressId': addressId,
      'domainName': domainName,
      'emailServiceName': emailServiceName,
      'resourceGroupName': resourceGroupName,
      'suppressionListName': suppressionListName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressId: pulumi.decodeInput(map['addressId'], pulumi.decodeString),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      emailServiceName: pulumi.decodeInput(
        map['emailServiceName'],
        pulumi.decodeString,
      ),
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
