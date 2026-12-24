// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_authorization.dart';

/// {@template pulumi_eventgrid_partner_configuration_args_doc}
/// The set of arguments for PartnerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_partner_configuration_args_doc}
class const PartnerConfigurationArgs({
  /// Location of the resource.
  final pulumi.Input<String?>? location,

  /// The details of authorized partners.
  final pulumi.Input<PartnerAuthorization?>? partnerAuthorization,

  /// Provisioning state of the partner configuration.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group within the user's subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags of the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'partnerAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            PartnerAuthorization,
            Map<String, dynamic>
          >(partnerAuthorization, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      partnerAuthorization: pulumi.decodeOptionalObjectInput(
        map['partnerAuthorization'],
        PartnerAuthorization.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
