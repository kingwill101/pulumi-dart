// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// DNS records are resource records that define how systems and services should behave when handling requests for a domain name. For example, when you add `A` records to your domain name's DNS records, you're informing other systems (such as your users' web browsers) to contact those IPv4 addresses to retrieve resources relevant to your domain name (such as your Hosting site files).
class const DnsRecordResponse({
  /// The domain name the record pertains to, e.g. `foo.bar.com.`.
  required final pulumi.Input<String> domainName,

  /// The data of the record. The meaning of the value depends on record type: - A and AAAA: IP addresses for the domain name. - CNAME: Another domain to check for records. - TXT: Arbitrary text strings associated with the domain name. Hosting uses TXT records to determine which Firebase projects have permission to act on the domain name's behalf. - CAA: The record's flags, tag, and value, e.g. `0 issue "pki.goog"`.
  required final pulumi.Input<String> rdata,

  /// An enum that indicates the a required action for this record.
  required final pulumi.Input<String> requiredAction,

  /// The record's type, which determines what data the record contains.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': domainName,
      'rdata': rdata,
      'requiredAction': requiredAction,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      rdata: pulumi.decodeInput(map['rdata'], pulumi.decodeString),
      requiredAction: pulumi.decodeInput(
        map['requiredAction'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
