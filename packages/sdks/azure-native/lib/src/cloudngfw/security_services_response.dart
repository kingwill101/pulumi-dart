// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// security services
class const SecurityServicesResponse({
  /// Anti spyware Profile data
  final pulumi.Input<String?>? antiSpywareProfile,

  /// anti virus profile data
  final pulumi.Input<String?>? antiVirusProfile,

  /// DNS Subscription profile data
  final pulumi.Input<String?>? dnsSubscription,

  /// File blocking profile data
  final pulumi.Input<String?>? fileBlockingProfile,

  /// Trusted Egress Decryption profile data
  final pulumi.Input<String?>? outboundTrustCertificate,

  /// Untrusted Egress Decryption profile data
  final pulumi.Input<String?>? outboundUnTrustCertificate,

  /// URL filtering profile data
  final pulumi.Input<String?>? urlFilteringProfile,

  /// IPs Vulnerability Profile Data
  final pulumi.Input<String?>? vulnerabilityProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'antiSpywareProfile': ?antiSpywareProfile,
      'antiVirusProfile': ?antiVirusProfile,
      'dnsSubscription': ?dnsSubscription,
      'fileBlockingProfile': ?fileBlockingProfile,
      'outboundTrustCertificate': ?outboundTrustCertificate,
      'outboundUnTrustCertificate': ?outboundUnTrustCertificate,
      'urlFilteringProfile': ?urlFilteringProfile,
      'vulnerabilityProfile': ?vulnerabilityProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      antiSpywareProfile: pulumi.decodeOptionalInput(
        map['antiSpywareProfile'],
        pulumi.decodeString,
      ),
      antiVirusProfile: pulumi.decodeOptionalInput(
        map['antiVirusProfile'],
        pulumi.decodeString,
      ),
      dnsSubscription: pulumi.decodeOptionalInput(
        map['dnsSubscription'],
        pulumi.decodeString,
      ),
      fileBlockingProfile: pulumi.decodeOptionalInput(
        map['fileBlockingProfile'],
        pulumi.decodeString,
      ),
      outboundTrustCertificate: pulumi.decodeOptionalInput(
        map['outboundTrustCertificate'],
        pulumi.decodeString,
      ),
      outboundUnTrustCertificate: pulumi.decodeOptionalInput(
        map['outboundUnTrustCertificate'],
        pulumi.decodeString,
      ),
      urlFilteringProfile: pulumi.decodeOptionalInput(
        map['urlFilteringProfile'],
        pulumi.decodeString,
      ),
      vulnerabilityProfile: pulumi.decodeOptionalInput(
        map['vulnerabilityProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
