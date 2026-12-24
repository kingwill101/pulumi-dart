// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default_client_policy_tl_certificate_file.dart';
import 'get_virtual_gateway_spec_backend_default_client_policy_tl_certificate_sd.dart';

class const GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificate({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateFile>
  >
  files,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateSd>
  >
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateFile
            >,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sds':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateSd
            >,
            List<Map<String, dynamic>>
          >(
            sds,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateSd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateFile
              .fromMap,
        ),
      ),
      sds: pulumi.decodeInput(
        map['sds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlCertificateSd
              .fromMap,
        ),
      ),
    );
  }
}
