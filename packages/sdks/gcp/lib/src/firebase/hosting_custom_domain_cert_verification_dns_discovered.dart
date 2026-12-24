// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosting_custom_domain_cert_verification_dns_discovered_record.dart';

class const HostingCustomDomainCertVerificationDnsDiscovered({
  /// The domain name the record pertains to, e.g. `foo.bar.com.`.
  final pulumi.Input<String?>? domainName,

  /// Records on the domain
  /// Structure is documented below.
  final pulumi.Input<
    List<HostingCustomDomainCertVerificationDnsDiscoveredRecord>?
  >?
  records,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'records':
          ?pulumi.Input.mapOptionalInputValue<
            List<HostingCustomDomainCertVerificationDnsDiscoveredRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<
                  HostingCustomDomainCertVerificationDnsDiscoveredRecord,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      records: pulumi.decodeOptionalInput(
        map['records'],
        (value) => pulumi.decodeObjectList(
          value,
          HostingCustomDomainCertVerificationDnsDiscoveredRecord.fromMap,
        ),
      ),
    );
  }
}
