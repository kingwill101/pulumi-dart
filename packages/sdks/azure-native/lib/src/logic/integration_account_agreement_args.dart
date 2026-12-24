// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agreement_content.dart';
import 'agreement_type.dart';
import 'business_identity.dart';

/// {@template pulumi_logic_integration_account_agreement_args_doc}
/// The set of arguments for IntegrationAccountAgreement.
/// {@endtemplate}
/// {@macro pulumi_logic_integration_account_agreement_args_doc}
class const IntegrationAccountAgreementArgs({
  /// The integration account agreement name.
  final pulumi.Input<String?>? agreementName,

  /// The agreement type.
  required final pulumi.Input<AgreementType> agreementType,

  /// The agreement content.
  required final pulumi.Input<AgreementContent> content,

  /// The business identity of the guest partner.
  required final pulumi.Input<BusinessIdentity> guestIdentity,

  /// The integration account partner that is set as guest partner for this agreement.
  required final pulumi.Input<String> guestPartner,

  /// The business identity of the host partner.
  required final pulumi.Input<BusinessIdentity> hostIdentity,

  /// The integration account partner that is set as host partner for this agreement.
  required final pulumi.Input<String> hostPartner,

  /// The integration account name.
  required final pulumi.Input<String> integrationAccountName,

  /// The resource location.
  final pulumi.Input<String?>? location,

  /// The metadata.
  final pulumi.Input<dynamic>? metadata,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementName': ?agreementName,
      'agreementType': pulumi.Input.mapInputValue<AgreementType, String>(
        agreementType,
        (value) => value.wireValue,
      ),
      'content':
          pulumi.Input.mapInputValue<AgreementContent, Map<String, dynamic>>(
            content,
            (value) => value.toMap(),
          ),
      'guestIdentity':
          pulumi.Input.mapInputValue<BusinessIdentity, Map<String, dynamic>>(
            guestIdentity,
            (value) => value.toMap(),
          ),
      'guestPartner': guestPartner,
      'hostIdentity':
          pulumi.Input.mapInputValue<BusinessIdentity, Map<String, dynamic>>(
            hostIdentity,
            (value) => value.toMap(),
          ),
      'hostPartner': hostPartner,
      'integrationAccountName': integrationAccountName,
      'location': ?location,
      'metadata': ?metadata,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementName: pulumi.decodeOptionalInput(
        map['agreementName'],
        pulumi.decodeString,
      ),
      agreementType: pulumi.decodeEnumInput(
        map['agreementType'],
        AgreementType.fromValue,
      ),
      content: pulumi.decodeObjectInput(
        map['content'],
        AgreementContent.fromMap,
      ),
      guestIdentity: pulumi.decodeObjectInput(
        map['guestIdentity'],
        BusinessIdentity.fromMap,
      ),
      guestPartner: pulumi.decodeInput(
        map['guestPartner'],
        pulumi.decodeString,
      ),
      hostIdentity: pulumi.decodeObjectInput(
        map['hostIdentity'],
        BusinessIdentity.fromMap,
      ),
      hostPartner: pulumi.decodeInput(map['hostPartner'], pulumi.decodeString),
      integrationAccountName: pulumi.decodeInput(
        map['integrationAccountName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(map['metadata'], (value) => value),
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
