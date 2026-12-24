// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_frontdoor_secret_secret_customer_certificate.dart';

class const GetFrontdoorSecretSecret({
  /// A `customerCertificate` block as defined below.
  required final pulumi.Input<List<GetFrontdoorSecretSecretCustomerCertificate>>
  customerCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerCertificates':
          pulumi.Input.mapInputValue<
            List<GetFrontdoorSecretSecretCustomerCertificate>,
            List<Map<String, dynamic>>
          >(
            customerCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  GetFrontdoorSecretSecretCustomerCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customerCertificates: pulumi.decodeInput(
        map['customerCertificates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFrontdoorSecretSecretCustomerCertificate.fromMap,
        ),
      ),
    );
  }
}
