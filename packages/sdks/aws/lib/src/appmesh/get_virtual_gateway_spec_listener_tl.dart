// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_listener_tl_certificate.dart';
import 'get_virtual_gateway_spec_listener_tl_validation.dart';

class const GetVirtualGatewaySpecListenerTl({
  required final pulumi.Input<List<GetVirtualGatewaySpecListenerTlCertificate>>
  certificates,
  required final pulumi.Input<String> mode,
  required final pulumi.Input<List<GetVirtualGatewaySpecListenerTlValidation>>
  validations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mode': mode,
      'validations':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlValidation>,
            List<Map<String, dynamic>>
          >(
            validations,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificates: pulumi.decodeInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlCertificate.fromMap,
        ),
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      validations: pulumi.decodeInput(
        map['validations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlValidation.fromMap,
        ),
      ),
    );
  }
}
