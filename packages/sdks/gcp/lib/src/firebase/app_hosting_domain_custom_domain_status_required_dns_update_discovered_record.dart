// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingDomainCustomDomainStatusRequiredDnsUpdateDiscoveredRecord({
  /// (Output)
  /// The domain the record pertains to, e.g. `foo.bar.com.`.
  final pulumi.Input<String?>? domainName,

  /// (Output)
  /// The data of the record. The meaning of the value depends on record type:
  /// - A and AAAA: IP addresses for the domain.
  /// - CNAME: Another domain to check for records.
  /// - TXT: Arbitrary text strings associated with the domain. App Hosting
  /// uses TXT records to determine which Firebase projects have
  /// permission to act on the domain's behalf.
  /// - CAA: The record's flags, tag, and value, e.g. `0 issue "pki.goog"`.
  final pulumi.Input<String?>? rdata,

  /// (Output)
  /// An enum that indicates which state(s) this DNS record applies to. Populated
  /// for all records with an `ADD` or `REMOVE` required action.
  final pulumi.Input<List<String>?>? relevantStates,

  /// (Output)
  /// An enum that indicates the a required action for this record. Populated
  /// when the record is part of a required change in a  `DnsUpdates`
  /// `discovered` or `desired` record set.
  /// Possible values:
  /// NONE
  /// ADD
  /// REMOVE
  final pulumi.Input<String?>? requiredAction,

  /// (Output)
  /// The record's type, which determines what data the record contains.
  /// Possible values:
  /// A
  /// CNAME
  /// TXT
  /// AAAA
  /// CAA
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainName': ?domainName,
      'rdata': ?rdata,
      'relevantStates': ?relevantStates,
      'requiredAction': ?requiredAction,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      rdata: pulumi.decodeOptionalInput(map['rdata'], pulumi.decodeString),
      relevantStates: pulumi.decodeOptionalInput(
        map['relevantStates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requiredAction: pulumi.decodeOptionalInput(
        map['requiredAction'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
