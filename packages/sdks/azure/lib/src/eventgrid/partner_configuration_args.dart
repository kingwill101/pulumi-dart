// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partner_configuration_partner_authorization.dart';

/// {@template pulumi_eventgrid_partner_configuration_partner_configuration_args_doc}
/// The set of arguments for PartnerConfiguration.
/// {@endtemplate}
/// {@macro pulumi_eventgrid_partner_configuration_partner_configuration_args_doc}
class const PartnerConfigurationArgs({
  /// Time used to validate the authorization expiration time for each authorized partner. Defaults to `7`.
  final pulumi.Input<int?>? defaultMaximumExpirationTimeInDays,

  /// One or more `partnerAuthorization` blocks as defined below.
  final pulumi.Input<List<PartnerConfigurationPartnerAuthorization>?>?
  partnerAuthorizations,

  /// The name of the Resource Group where the Event Grid Partner Configuration should exist. Changing this forces a new Event Grid Partner Configuration to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Event Grid Partner Configuration.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultMaximumExpirationTimeInDays': ?defaultMaximumExpirationTimeInDays,
      'partnerAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartnerConfigurationPartnerAuthorization>,
            List<Map<String, dynamic>>
          >(
            partnerAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  PartnerConfigurationPartnerAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultMaximumExpirationTimeInDays: pulumi.decodeOptionalInput(
        map['defaultMaximumExpirationTimeInDays'],
        pulumi.decodeInt,
      ),
      partnerAuthorizations: pulumi.decodeOptionalInput(
        map['partnerAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          PartnerConfigurationPartnerAuthorization.fromMap,
        ),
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
