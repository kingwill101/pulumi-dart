// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hosting_custom_domain_required_dns_update_discovered_record.dart';

class const HostingCustomDomainRequiredDnsUpdateDiscovered({
  /// The domain name the record pertains to, e.g. `foo.bar.com.`.
  final pulumi.Input<String?>? domainName,

  /// Records on the domain
  /// Structure is documented below.
  final pulumi.Input<
    List<HostingCustomDomainRequiredDnsUpdateDiscoveredRecord>?
  >?
  records,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'records':
          ?pulumi.Input.mapOptionalInputValue<
            List<HostingCustomDomainRequiredDnsUpdateDiscoveredRecord>,
            List<Map<String, dynamic>>
          >(
            records,
            (value) =>
                pulumi.Input.encodeList<
                  HostingCustomDomainRequiredDnsUpdateDiscoveredRecord,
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
          HostingCustomDomainRequiredDnsUpdateDiscoveredRecord.fromMap,
        ),
      ),
    );
  }
}
