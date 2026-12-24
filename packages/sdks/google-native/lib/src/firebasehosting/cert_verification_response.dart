// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_updates_response.dart';
import 'http_update_response.dart';

/// A set of ACME challenges you can use to allow Hosting to create an SSL certificate for your domain name before directing traffic to Hosting servers. Use either the DNS or HTTP challenge; it's not necessary to provide both.
class const CertVerificationResponse({
  /// A `TXT` record to add to your DNS records that confirms your intent to let Hosting create an SSL cert for your domain name.
  required final pulumi.Input<DnsUpdatesResponse> dns,

  /// A file to add to your existing, non-Hosting hosting service that confirms your intent to let Hosting create an SSL cert for your domain name.
  required final pulumi.Input<HttpUpdateResponse> http,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dns':
          pulumi.Input.mapInputValue<DnsUpdatesResponse, Map<String, dynamic>>(
            dns,
            (value) => value.toMap(),
          ),
      'http':
          pulumi.Input.mapInputValue<HttpUpdateResponse, Map<String, dynamic>>(
            http,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dns: pulumi.decodeObjectInput(map['dns'], DnsUpdatesResponse.fromMap),
      http: pulumi.decodeObjectInput(map['http'], HttpUpdateResponse.fromMap),
    );
  }
}
