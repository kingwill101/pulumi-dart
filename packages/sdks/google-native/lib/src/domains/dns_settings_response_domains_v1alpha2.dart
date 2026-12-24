// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_dns_response_domains_v1alpha2.dart';
import 'glue_record_response_domains_v1alpha2.dart';
import 'google_domains_dns_response_domains_v1alpha2.dart';

/// Defines the DNS configuration of a `Registration`, including name servers, DNSSEC, and glue records.
class const DnsSettingsResponseDomainsV1alpha2({
  /// An arbitrary DNS provider identified by its name servers.
  required final pulumi.Input<CustomDnsResponseDomainsV1alpha2> customDns,

  /// The list of glue records for this `Registration`. Commonly empty.
  required final pulumi.Input<List<GlueRecordResponseDomainsV1alpha2>>
  glueRecords,

  /// Deprecated: For more information, see [Cloud Domains feature deprecation](https://cloud.google.com/domains/docs/deprecations/feature-deprecations) The free DNS zone provided by [Google Domains](https://domains.google/).
  required final pulumi.Input<GoogleDomainsDnsResponseDomainsV1alpha2>
  googleDomainsDns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDns':
          pulumi.Input.mapInputValue<
            CustomDnsResponseDomainsV1alpha2,
            Map<String, dynamic>
          >(customDns, (value) => value.toMap()),
      'glueRecords':
          pulumi.Input.mapInputValue<
            List<GlueRecordResponseDomainsV1alpha2>,
            List<Map<String, dynamic>>
          >(
            glueRecords,
            (value) =>
                pulumi.Input.encodeList<
                  GlueRecordResponseDomainsV1alpha2,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'googleDomainsDns':
          pulumi.Input.mapInputValue<
            GoogleDomainsDnsResponseDomainsV1alpha2,
            Map<String, dynamic>
          >(googleDomainsDns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDns: pulumi.decodeObjectInput(
        map['customDns'],
        CustomDnsResponseDomainsV1alpha2.fromMap,
      ),
      glueRecords: pulumi.decodeInput(
        map['glueRecords'],
        (value) => pulumi.decodeObjectList(
          value,
          GlueRecordResponseDomainsV1alpha2.fromMap,
        ),
      ),
      googleDomainsDns: pulumi.decodeObjectInput(
        map['googleDomainsDns'],
        GoogleDomainsDnsResponseDomainsV1alpha2.fromMap,
      ),
    );
  }
}
