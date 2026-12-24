// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_partner_business_identity.dart';

/// {@template pulumi_logicapps_integration_account_partner_integration_account_partner_args_doc}
/// The set of arguments for IntegrationAccountPartner.
/// {@endtemplate}
/// {@macro pulumi_logicapps_integration_account_partner_integration_account_partner_args_doc}
class const IntegrationAccountPartnerArgs({
  /// A `businessIdentity` block as documented below.
  required final pulumi.Input<List<IntegrationAccountPartnerBusinessIdentity>>
  businessIdentities,

  /// The name of the Logic App Integration Account. Changing this forces a new Logic App Integration Account Partner to be created.
  required final pulumi.Input<String> integrationAccountName,

  /// A JSON mapping of any Metadata for this Logic App Integration Account Partner.
  final pulumi.Input<String?>? metadata,

  /// The name which should be used for this Logic App Integration Account Partner. Changing this forces a new Logic App Integration Account Partner to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Logic App Integration Account Partner should exist. Changing this forces a new Logic App Integration Account Partner to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'businessIdentities':
          pulumi.Input.mapInputValue<
            List<IntegrationAccountPartnerBusinessIdentity>,
            List<Map<String, dynamic>>
          >(
            businessIdentities,
            (value) =>
                pulumi.Input.encodeList<
                  IntegrationAccountPartnerBusinessIdentity,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'integrationAccountName': integrationAccountName,
      'metadata': ?metadata,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      businessIdentities: pulumi.decodeInput(
        map['businessIdentities'],
        (value) => pulumi.decodeObjectList(
          value,
          IntegrationAccountPartnerBusinessIdentity.fromMap,
        ),
      ),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
