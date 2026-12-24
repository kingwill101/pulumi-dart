// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agreement_content_response.dart';
import 'business_identity_response.dart';

/// Result data returned by getIntegrationAccountAgreement.
class const GetIntegrationAccountAgreementResult({
  /// The agreement type.
  final String? agreementType,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The changed time.
  final String? changedTime,

  /// The agreement content.
  final AgreementContentResponse? content,

  /// The created time.
  final String? createdTime,

  /// The business identity of the guest partner.
  final BusinessIdentityResponse? guestIdentity,

  /// The integration account partner that is set as guest partner for this agreement.
  final String? guestPartner,

  /// The business identity of the host partner.
  final BusinessIdentityResponse? hostIdentity,

  /// The integration account partner that is set as host partner for this agreement.
  final String? hostPartner,

  /// The resource id.
  final String? id,

  /// The resource location.
  final String? location,

  /// The metadata.
  final dynamic metadata,

  /// Gets the resource name.
  final String? name,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementType': ?agreementType,
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'content': ?content?.toMap(),
      'createdTime': ?createdTime,
      'guestIdentity': ?guestIdentity?.toMap(),
      'guestPartner': ?guestPartner,
      'hostIdentity': ?hostIdentity?.toMap(),
      'hostPartner': ?hostPartner,
      'id': ?id,
      'location': ?location,
      'metadata': ?metadata,
      'name': ?name,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementType: pulumi.decodeOptional(
        map['agreementType'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeNullableObject(
        map['content'],
        AgreementContentResponse.fromMap,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      guestIdentity: pulumi.decodeNullableObject(
        map['guestIdentity'],
        BusinessIdentityResponse.fromMap,
      ),
      guestPartner: pulumi.decodeOptional(
        map['guestPartner'],
        pulumi.decodeString,
      ),
      hostIdentity: pulumi.decodeNullableObject(
        map['hostIdentity'],
        BusinessIdentityResponse.fromMap,
      ),
      hostPartner: pulumi.decodeOptional(
        map['hostPartner'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(map['metadata'], (value) => value),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
