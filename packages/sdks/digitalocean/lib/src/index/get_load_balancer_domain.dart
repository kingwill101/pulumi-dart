// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerDomain({
  /// certificate ID for TLS handshaking
  required final pulumi.Input<String> certificateId,

  /// name of certificate required for TLS handshaking
  required final pulumi.Input<String> certificateName,

  /// flag indicating if domain is managed by DigitalOcean
  required final pulumi.Input<bool> isManaged,

  /// The name of load balancer.
  required final pulumi.Input<String> name,

  /// list of domain SSL validation errors
  required final pulumi.Input<List<String>> sslValidationErrorReasons,

  /// list of domain verification errors
  required final pulumi.Input<List<String>> verificationErrorReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': certificateId,
      'certificateName': certificateName,
      'isManaged': isManaged,
      'name': name,
      'sslValidationErrorReasons': sslValidationErrorReasons,
      'verificationErrorReasons': verificationErrorReasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      isManaged: pulumi.decodeInput(map['isManaged'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sslValidationErrorReasons: pulumi.decodeInput(
        map['sslValidationErrorReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verificationErrorReasons: pulumi.decodeInput(
        map['verificationErrorReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
