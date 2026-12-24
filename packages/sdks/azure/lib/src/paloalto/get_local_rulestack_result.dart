// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLocalRulestack.
class const GetLocalRulestackResult({
  /// The Anti-Spyware setting used by the Palo Alto Networks Rulestack.
  final String? antiSpywareProfile,

  /// The Anti-Virus setting used by the Palo Alto Networks Rulestack.
  final String? antiVirusProfile,

  /// The description of the Palo Alto Networks Rulestack.
  final String? description,

  /// The DNS Subscription setting used by the Palo Alto Networks Rulestack.
  final String? dnsSubscription,

  /// The File Blocking Profile used by the Palo Alto Networks Rulestack.
  final String? fileBlockingProfile,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the Palo Alto Networks Rulestack exists.
  final String? location,
  final String? name,

  /// The trusted egress decryption profile data for the Palo Alto Networks Rulestack.
  final String? outboundTrustCertificate,

  /// The untrusted egress decryption profile data for the Palo Alto Networks Rulestack.
  final String? outboundUntrustCertificate,
  final String? resourceGroupName,

  /// The URL Filtering Profile used by the Palo Alto Networks Rulestack.
  final String? urlFilteringProfile,

  /// The Vulnerability Profile used by the Palo Alto Networks Rulestack.
  final String? vulnerabilityProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'antiSpywareProfile': ?antiSpywareProfile,
      'antiVirusProfile': ?antiVirusProfile,
      'description': ?description,
      'dnsSubscription': ?dnsSubscription,
      'fileBlockingProfile': ?fileBlockingProfile,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'outboundTrustCertificate': ?outboundTrustCertificate,
      'outboundUntrustCertificate': ?outboundUntrustCertificate,
      'resourceGroupName': ?resourceGroupName,
      'urlFilteringProfile': ?urlFilteringProfile,
      'vulnerabilityProfile': ?vulnerabilityProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      antiSpywareProfile: pulumi.decodeOptional(
        map['antiSpywareProfile'],
        pulumi.decodeString,
      ),
      antiVirusProfile: pulumi.decodeOptional(
        map['antiVirusProfile'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dnsSubscription: pulumi.decodeOptional(
        map['dnsSubscription'],
        pulumi.decodeString,
      ),
      fileBlockingProfile: pulumi.decodeOptional(
        map['fileBlockingProfile'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundTrustCertificate: pulumi.decodeOptional(
        map['outboundTrustCertificate'],
        pulumi.decodeString,
      ),
      outboundUntrustCertificate: pulumi.decodeOptional(
        map['outboundUntrustCertificate'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      urlFilteringProfile: pulumi.decodeOptional(
        map['urlFilteringProfile'],
        pulumi.decodeString,
      ),
      vulnerabilityProfile: pulumi.decodeOptional(
        map['vulnerabilityProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
