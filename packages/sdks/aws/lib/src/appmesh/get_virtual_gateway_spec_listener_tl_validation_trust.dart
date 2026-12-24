// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_listener_tl_validation_trust_file.dart';
import 'get_virtual_gateway_spec_listener_tl_validation_trust_sd.dart';

class const GetVirtualGatewaySpecListenerTlValidationTrust({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlValidationTrustFile>
  >
  files,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlValidationTrustSd>
  >
  sds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlValidationTrustFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlValidationTrustFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sds':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlValidationTrustSd>,
            List<Map<String, dynamic>>
          >(
            sds,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlValidationTrustSd,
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
          GetVirtualGatewaySpecListenerTlValidationTrustFile.fromMap,
        ),
      ),
      sds: pulumi.decodeInput(
        map['sds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlValidationTrustSd.fromMap,
        ),
      ),
    );
  }
}
