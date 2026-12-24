// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosting_custom_domain_cert_verification_dns.dart';
import 'hosting_custom_domain_cert_verification_http.dart';

class const HostingCustomDomainCertVerification({
  /// A `TXT` record to add to your DNS records that confirms your intent to
  /// let Hosting create an SSL cert for your domain name.
  /// Structure is documented below.
  final pulumi.Input<HostingCustomDomainCertVerificationDns?>? dns,

  /// A file to add to your existing, non-Hosting hosting service that confirms
  /// your intent to let Hosting create an SSL cert for your domain name.
  /// Structure is documented below.
  final pulumi.Input<HostingCustomDomainCertVerificationHttp?>? http,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dns':
          ?pulumi.Input.mapOptionalInputValue<
            HostingCustomDomainCertVerificationDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'http':
          ?pulumi.Input.mapOptionalInputValue<
            HostingCustomDomainCertVerificationHttp,
            Map<String, dynamic>
          >(http, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dns: pulumi.decodeOptionalObjectInput(
        map['dns'],
        HostingCustomDomainCertVerificationDns.fromMap,
      ),
      http: pulumi.decodeOptionalObjectInput(
        map['http'],
        HostingCustomDomainCertVerificationHttp.fromMap,
      ),
    );
  }
}
