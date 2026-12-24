// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_partner_registration_args_doc}
/// Arguments for getPartnerRegistration.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_partner_registration_args_doc}
class const GetPartnerRegistrationArgs({
  /// Name of the partner registration.
  required final pulumi.Input<String> partnerRegistrationName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerRegistrationName': partnerRegistrationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerRegistrationName: pulumi.decodeInput(
        map['partnerRegistrationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
