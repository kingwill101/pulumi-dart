// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_backend_default_client_policy_tl_validation_trust_acm.dart';
import 'get_virtual_gateway_spec_backend_default_client_policy_tl_validation_trust_file.dart';
import 'get_virtual_gateway_spec_backend_default_client_policy_tl_validation_trust_sd.dart';

class const GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrust({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustAcm>
  >
  acms,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustFile>
  >
  files,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustSd>
  >
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acms':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustAcm
            >,
            List<Map<String, dynamic>>
          >(
            acms,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustAcm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'files':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustFile
            >,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sds':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustSd
            >,
            List<Map<String, dynamic>>
          >(
            sds,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustSd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acms: pulumi.decodeInput(
        map['acms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustAcm
              .fromMap,
        ),
      ),
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustFile
              .fromMap,
        ),
      ),
      sds: pulumi.decodeInput(
        map['sds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecBackendDefaultClientPolicyTlValidationTrustSd
              .fromMap,
        ),
      ),
    );
  }
}
