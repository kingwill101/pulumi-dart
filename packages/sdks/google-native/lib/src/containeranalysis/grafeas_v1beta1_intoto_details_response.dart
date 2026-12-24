// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'grafeas_v1beta1_intoto_signature_response.dart';
import 'link_response.dart';

/// This corresponds to a signed in-toto link - it is made up of one or more signatures and the in-toto link itself. This is used for occurrences of a Grafeas in-toto note.
class const GrafeasV1beta1IntotoDetailsResponse({
  required final pulumi.Input<List<GrafeasV1beta1IntotoSignatureResponse>>
  signatures,
  required final pulumi.Input<LinkResponse> signed,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'signatures':
          pulumi.Input.mapInputValue<
            List<GrafeasV1beta1IntotoSignatureResponse>,
            List<Map<String, dynamic>>
          >(
            signatures,
            (value) =>
                pulumi.Input.encodeList<
                  GrafeasV1beta1IntotoSignatureResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'signed': pulumi.Input.mapInputValue<LinkResponse, Map<String, dynamic>>(
        signed,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      signatures: pulumi.decodeInput(
        map['signatures'],
        (value) => pulumi.decodeObjectList(
          value,
          GrafeasV1beta1IntotoSignatureResponse.fromMap,
        ),
      ),
      signed: pulumi.decodeObjectInput(map['signed'], LinkResponse.fromMap),
    );
  }
}
