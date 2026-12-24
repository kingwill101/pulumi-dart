// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_cert_info_response.dart';

class const GoogleCloudApigeeV1CertificateResponse({
  /// Chain of certificates under this name.
  required final pulumi.Input<List<GoogleCloudApigeeV1CertInfoResponse>>
  certInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certInfo':
          pulumi.Input.mapInputValue<
            List<GoogleCloudApigeeV1CertInfoResponse>,
            List<Map<String, dynamic>>
          >(
            certInfo,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudApigeeV1CertInfoResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certInfo: pulumi.decodeInput(
        map['certInfo'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudApigeeV1CertInfoResponse.fromMap,
        ),
      ),
    );
  }
}
