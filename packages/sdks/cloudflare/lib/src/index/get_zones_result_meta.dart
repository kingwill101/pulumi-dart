// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZonesResultMeta({
  /// The zone is only configured for CDN.
  required final pulumi.Input<bool> cdnOnly,

  /// Number of Custom Certificates the zone can have.
  required final pulumi.Input<int> customCertificateQuota,

  /// The zone is only configured for DNS.
  required final pulumi.Input<bool> dnsOnly,

  /// The zone is setup with Foundation DNS.
  required final pulumi.Input<bool> foundationDns,

  /// Number of Page Rules a zone can have.
  required final pulumi.Input<int> pageRuleQuota,

  /// The zone has been flagged for phishing.
  required final pulumi.Input<bool> phishingDetected,
  required final pulumi.Input<int> step,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cdnOnly': cdnOnly,
      'customCertificateQuota': customCertificateQuota,
      'dnsOnly': dnsOnly,
      'foundationDns': foundationDns,
      'pageRuleQuota': pageRuleQuota,
      'phishingDetected': phishingDetected,
      'step': step,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cdnOnly: pulumi.decodeInput(map['cdnOnly'], pulumi.decodeBool),
      customCertificateQuota: pulumi.decodeInput(
        map['customCertificateQuota'],
        pulumi.decodeInt,
      ),
      dnsOnly: pulumi.decodeInput(map['dnsOnly'], pulumi.decodeBool),
      foundationDns: pulumi.decodeInput(
        map['foundationDns'],
        pulumi.decodeBool,
      ),
      pageRuleQuota: pulumi.decodeInput(map['pageRuleQuota'], pulumi.decodeInt),
      phishingDetected: pulumi.decodeInput(
        map['phishingDetected'],
        pulumi.decodeBool,
      ),
      step: pulumi.decodeInput(map['step'], pulumi.decodeInt),
    );
  }
}
