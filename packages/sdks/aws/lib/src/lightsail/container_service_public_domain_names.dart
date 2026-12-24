// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_service_public_domain_names_certificate.dart';

class const ContainerServicePublicDomainNames({
  /// Set of certificate configurations for the public domain names. Each element contains the following attributes:
  required final pulumi.Input<
    List<ContainerServicePublicDomainNamesCertificate>
  >
  certificates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificates':
          pulumi.Input.mapInputValue<
            List<ContainerServicePublicDomainNamesCertificate>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerServicePublicDomainNamesCertificate,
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
          ContainerServicePublicDomainNamesCertificate.fromMap,
        ),
      ),
    );
  }
}
