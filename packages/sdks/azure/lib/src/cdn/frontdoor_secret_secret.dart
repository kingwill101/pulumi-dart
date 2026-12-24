// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'frontdoor_secret_secret_customer_certificate.dart';

class const FrontdoorSecretSecret({
  /// A `customerCertificate` block as defined below. Changing this forces a new Front Door Secret to be created.
  required final pulumi.Input<List<FrontdoorSecretSecretCustomerCertificate>>
  customerCertificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customerCertificates':
          pulumi.Input.mapInputValue<
            List<FrontdoorSecretSecretCustomerCertificate>,
            List<Map<String, dynamic>>
          >(
            customerCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  FrontdoorSecretSecretCustomerCertificate,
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
          FrontdoorSecretSecretCustomerCertificate.fromMap,
        ),
      ),
    );
  }
}
