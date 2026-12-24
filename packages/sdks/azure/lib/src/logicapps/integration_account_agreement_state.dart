// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'integration_account_agreement_guest_identity.dart';
import 'integration_account_agreement_host_identity.dart';

/// Input properties used for looking up and filtering IntegrationAccountAgreement resources.
class const IntegrationAccountAgreementState({
  /// The type of the Logic App Integration Account Agreement. Possible values are `AS2`, `X12` and `Edifact`.
  final pulumi.Input<String?>? agreementType,

  /// The content of the Logic App Integration Account Agreement.
  final pulumi.Input<String?>? content,

  /// A `guestIdentity` block as documented below.
  final pulumi.Input<IntegrationAccountAgreementGuestIdentity?>? guestIdentity,

  /// The name of the guest Logic App Integration Account Partner.
  final pulumi.Input<String?>? guestPartnerName,

  /// A `hostIdentity` block as documented below.
  final pulumi.Input<IntegrationAccountAgreementHostIdentity?>? hostIdentity,

  /// The name of the host Logic App Integration Account Partner.
  final pulumi.Input<String?>? hostPartnerName,

  /// The name of the Logic App Integration Account. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? integrationAccountName,

  /// The metadata of the Logic App Integration Account Agreement.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// The name which should be used for this Logic App Integration Account Agreement. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Logic App Integration Account Agreement should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementType': ?agreementType,
      'content': ?content,
      'guestIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountAgreementGuestIdentity,
            Map<String, dynamic>
          >(guestIdentity, (value) => value.toMap()),
      'guestPartnerName': ?guestPartnerName,
      'hostIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            IntegrationAccountAgreementHostIdentity,
            Map<String, dynamic>
          >(hostIdentity, (value) => value.toMap()),
      'hostPartnerName': ?hostPartnerName,
      'integrationAccountName': ?integrationAccountName,
      'metadata': ?metadata,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementType: pulumi.decodeOptionalInput(
        map['agreementType'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      guestIdentity: pulumi.decodeOptionalObjectInput(
        map['guestIdentity'],
        IntegrationAccountAgreementGuestIdentity.fromMap,
      ),
      guestPartnerName: pulumi.decodeOptionalInput(
        map['guestPartnerName'],
        pulumi.decodeString,
      ),
      hostIdentity: pulumi.decodeOptionalObjectInput(
        map['hostIdentity'],
        IntegrationAccountAgreementHostIdentity.fromMap,
      ),
      hostPartnerName: pulumi.decodeOptionalInput(
        map['hostPartnerName'],
        pulumi.decodeString,
      ),
      integrationAccountName: pulumi.decodeOptionalInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
