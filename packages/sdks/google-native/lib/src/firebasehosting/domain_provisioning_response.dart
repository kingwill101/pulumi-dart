// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_dns_challenge_response.dart';
import 'cert_http_challenge_response.dart';

/// The current certificate provisioning status information for a domain.
class const DomainProvisioningResponse({
  /// The TXT records (for the certificate challenge) that were found at the last DNS fetch.
  required final pulumi.Input<List<String>> certChallengeDiscoveredTxt,

  /// The DNS challenge for generating a certificate.
  required final pulumi.Input<CertDnsChallengeResponse> certChallengeDns,

  /// The HTTP challenge for generating a certificate.
  required final pulumi.Input<CertHttpChallengeResponse> certChallengeHttp,

  /// The certificate provisioning status; updated when Firebase Hosting provisions an SSL certificate for the domain.
  required final pulumi.Input<String> certStatus,

  /// The IPs found at the last DNS fetch.
  required final pulumi.Input<List<String>> discoveredIps,

  /// The time at which the last DNS fetch occurred.
  required final pulumi.Input<String> dnsFetchTime,

  /// The DNS record match status as of the last DNS fetch.
  required final pulumi.Input<String> dnsStatus,

  /// The list of IPs to which the domain is expected to resolve.
  required final pulumi.Input<List<String>> expectedIps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certChallengeDiscoveredTxt': certChallengeDiscoveredTxt,
      'certChallengeDns':
          pulumi.Input.mapInputValue<
            CertDnsChallengeResponse,
            Map<String, dynamic>
          >(certChallengeDns, (value) => value.toMap()),
      'certChallengeHttp':
          pulumi.Input.mapInputValue<
            CertHttpChallengeResponse,
            Map<String, dynamic>
          >(certChallengeHttp, (value) => value.toMap()),
      'certStatus': certStatus,
      'discoveredIps': discoveredIps,
      'dnsFetchTime': dnsFetchTime,
      'dnsStatus': dnsStatus,
      'expectedIps': expectedIps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certChallengeDiscoveredTxt: pulumi.decodeInput(
        map['certChallengeDiscoveredTxt'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      certChallengeDns: pulumi.decodeObjectInput(
        map['certChallengeDns'],
        CertDnsChallengeResponse.fromMap,
      ),
      certChallengeHttp: pulumi.decodeObjectInput(
        map['certChallengeHttp'],
        CertHttpChallengeResponse.fromMap,
      ),
      certStatus: pulumi.decodeInput(map['certStatus'], pulumi.decodeString),
      discoveredIps: pulumi.decodeInput(
        map['discoveredIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsFetchTime: pulumi.decodeInput(
        map['dnsFetchTime'],
        pulumi.decodeString,
      ),
      dnsStatus: pulumi.decodeInput(map['dnsStatus'], pulumi.decodeString),
      expectedIps: pulumi.decodeInput(
        map['expectedIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
