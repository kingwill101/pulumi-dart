// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'certificate_attributes_response.dart';

/// Resource representing the Endpoint Verification-specific attributes of a Device. https://cloud.google.com/endpoint-verification/docs/overview
class const EndpointVerificationSpecificAttributesResponse({
  /// Details of certificates.
  required final pulumi.Input<List<CertificateAttributesResponse>>
  certificateAttributes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateAttributes':
          pulumi.Input.mapInputValue<
            List<CertificateAttributesResponse>,
            List<Map<String, dynamic>>
          >(
            certificateAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateAttributesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateAttributes: pulumi.decodeInput(
        map['certificateAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateAttributesResponse.fromMap,
        ),
      ),
    );
  }
}
