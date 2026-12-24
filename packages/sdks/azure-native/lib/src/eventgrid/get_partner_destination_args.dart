// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_partner_destination_args_doc}
/// Arguments for getPartnerDestination.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_partner_destination_args_doc}
class const GetPartnerDestinationArgs({
  /// Name of the partner destination.
  required final pulumi.Input<String> partnerDestinationName,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'partnerDestinationName': partnerDestinationName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partnerDestinationName: pulumi.decodeInput(
        map['partnerDestinationName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
