// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_listener_tl_validation_subject_alternative_name.dart';
import 'get_virtual_gateway_spec_listener_tl_validation_trust.dart';

class const GetVirtualGatewaySpecListenerTlValidation({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlValidationSubjectAlternativeName>
  >
  subjectAlternativeNames,
  required final pulumi.Input<
    List<GetVirtualGatewaySpecListenerTlValidationTrust>
  >
  trusts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subjectAlternativeNames':
          pulumi.Input.mapInputValue<
            List<
              GetVirtualGatewaySpecListenerTlValidationSubjectAlternativeName
            >,
            List<Map<String, dynamic>>
          >(
            subjectAlternativeNames,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlValidationSubjectAlternativeName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trusts':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecListenerTlValidationTrust>,
            List<Map<String, dynamic>>
          >(
            trusts,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecListenerTlValidationTrust,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subjectAlternativeNames: pulumi.decodeInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlValidationSubjectAlternativeName
              .fromMap,
        ),
      ),
      trusts: pulumi.decodeInput(
        map['trusts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecListenerTlValidationTrust.fromMap,
        ),
      ),
    );
  }
}
