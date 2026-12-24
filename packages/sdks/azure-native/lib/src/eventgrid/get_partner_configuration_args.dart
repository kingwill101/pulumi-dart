// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventgrid_get_partner_configuration_args_doc}
/// Arguments for getPartnerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_get_partner_configuration_args_doc}
class const GetPartnerConfigurationArgs({
  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'resourceGroupName': resourceGroupName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
