// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contact_detail_response.dart';

/// Result data returned by getPeerAsn.
class const GetPeerAsnResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The error message for the validation state
  final String? errorMessage,

  /// The ID of the resource.
  final String? id,

  /// The name of the resource.
  final String? name,

  /// The Autonomous System Number (ASN) of the peer.
  final int? peerAsn,

  /// The contact details of the peer.
  final List<ContactDetailResponse>? peerContactDetail,

  /// The name of the peer.
  final String? peerName,

  /// The type of the resource.
  final String? type,

  /// The validation state of the ASN associated with the peer.
  final String? validationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'errorMessage': ?errorMessage,
      'id': ?id,
      'name': ?name,
      'peerAsn': ?peerAsn,
      'peerContactDetail': ?switch (peerContactDetail) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ContactDetailResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'peerName': ?peerName,
      'type': ?type,
      'validationState': ?validationState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      peerAsn: pulumi.decodeOptional(map['peerAsn'], pulumi.decodeInt),
      peerContactDetail: pulumi.decodeOptional(
        map['peerContactDetail'],
        (value) =>
            pulumi.decodeObjectList(value, ContactDetailResponse.fromMap),
      ),
      peerName: pulumi.decodeOptional(map['peerName'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationState: pulumi.decodeOptional(
        map['validationState'],
        pulumi.decodeString,
      ),
    );
  }
}
