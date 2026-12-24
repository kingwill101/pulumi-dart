// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerDomain({
  /// **Deprecated** The certificate ID to be used for TLS handshaking.
  final pulumi.Input<String?>? certificateId,

  /// The certificate name to be used for TLS handshaking.
  ///
  /// After create and after update when `domains` changes, the provider polls the load balancer (for up to 15 minutes) until each non-managed domain’s `certificateName` reported by the API matches the configuration. That reduces race conditions when replacing `digitalocean.Certificate` resources that use `createBeforeDestroy`.
  final pulumi.Input<String?>? certificateName,

  /// Control flag to specify whether the domain is managed by DigitalOcean.
  final pulumi.Input<bool?>? isManaged,

  /// The domain name to be used for ingressing traffic to a Global Load Balancer.
  required final pulumi.Input<String> name,

  /// list of domain SSL validation errors
  final pulumi.Input<List<String>?>? sslValidationErrorReasons,

  /// list of domain verification errors
  final pulumi.Input<List<String>?>? verificationErrorReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'certificateName': ?certificateName,
      'isManaged': ?isManaged,
      'name': name,
      'sslValidationErrorReasons': ?sslValidationErrorReasons,
      'verificationErrorReasons': ?verificationErrorReasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      certificateName: pulumi.decodeOptionalInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      isManaged: pulumi.decodeOptionalInput(
        map['isManaged'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      sslValidationErrorReasons: pulumi.decodeOptionalInput(
        map['sslValidationErrorReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      verificationErrorReasons: pulumi.decodeOptionalInput(
        map['verificationErrorReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
