// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_partner_registration_get_partner_registration_args_doc}
/// Arguments for getPartnerRegistration.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_partner_registration_get_partner_registration_args_doc}
class const GetPartnerRegistrationArgs({
  /// The name of the EventGrid Partner Registration resource.
  required final pulumi.Input<String> name,

  /// The name of the resource group in which the EventGrid Partner Registration exists.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
