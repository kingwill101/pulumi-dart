// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZoneMeta({
  /// The zone is only configured for CDN.
  final pulumi.Input<bool?>? cdnOnly,

  /// Number of Custom Certificates the zone can have.
  final pulumi.Input<int?>? customCertificateQuota,

  /// The zone is only configured for DNS.
  final pulumi.Input<bool?>? dnsOnly,

  /// The zone is setup with Foundation DNS.
  final pulumi.Input<bool?>? foundationDns,

  /// Number of Page Rules a zone can have.
  final pulumi.Input<int?>? pageRuleQuota,

  /// The zone has been flagged for phishing.
  final pulumi.Input<bool?>? phishingDetected,
  final pulumi.Input<int?>? step,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnOnly': ?cdnOnly,
      'customCertificateQuota': ?customCertificateQuota,
      'dnsOnly': ?dnsOnly,
      'foundationDns': ?foundationDns,
      'pageRuleQuota': ?pageRuleQuota,
      'phishingDetected': ?phishingDetected,
      'step': ?step,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnOnly: pulumi.decodeOptionalInput(map['cdnOnly'], pulumi.decodeBool),
      customCertificateQuota: pulumi.decodeOptionalInput(
        map['customCertificateQuota'],
        pulumi.decodeInt,
      ),
      dnsOnly: pulumi.decodeOptionalInput(map['dnsOnly'], pulumi.decodeBool),
      foundationDns: pulumi.decodeOptionalInput(
        map['foundationDns'],
        pulumi.decodeBool,
      ),
      pageRuleQuota: pulumi.decodeOptionalInput(
        map['pageRuleQuota'],
        pulumi.decodeInt,
      ),
      phishingDetected: pulumi.decodeOptionalInput(
        map['phishingDetected'],
        pulumi.decodeBool,
      ),
      step: pulumi.decodeOptionalInput(map['step'], pulumi.decodeInt),
    );
  }
}
