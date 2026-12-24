// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_dns.dart';
import 'glue_record.dart';
import 'google_domains_dns.dart';

/// Defines the DNS configuration of a `Registration`, including name servers, DNSSEC, and glue records.
class const DnsSettings({
  /// An arbitrary DNS provider identified by its name servers.
  final pulumi.Input<CustomDns?>? customDns,

  /// The list of glue records for this `Registration`. Commonly empty.
  final pulumi.Input<List<GlueRecord>?>? glueRecords,

  /// Deprecated: For more information, see [Cloud Domains feature deprecation](https://cloud.google.com/domains/docs/deprecations/feature-deprecations) The free DNS zone provided by [Google Domains](https://domains.google/).
  final pulumi.Input<GoogleDomainsDns?>? googleDomainsDns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDns':
          ?pulumi.Input.mapOptionalInputValue<CustomDns, Map<String, dynamic>>(
            customDns,
            (value) => value.toMap(),
          ),
      'glueRecords':
          ?pulumi.Input.mapOptionalInputValue<
            List<GlueRecord>,
            List<Map<String, dynamic>>
          >(
            glueRecords,
            (value) =>
                pulumi.Input.encodeList<GlueRecord, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'googleDomainsDns':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleDomainsDns,
            Map<String, dynamic>
          >(googleDomainsDns, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customDns: pulumi.decodeOptionalObjectInput(
        map['customDns'],
        CustomDns.fromMap,
      ),
      glueRecords: pulumi.decodeOptionalInput(
        map['glueRecords'],
        (value) => pulumi.decodeObjectList(value, GlueRecord.fromMap),
      ),
      googleDomainsDns: pulumi.decodeOptionalObjectInput(
        map['googleDomainsDns'],
        GoogleDomainsDns.fromMap,
      ),
    );
  }
}
