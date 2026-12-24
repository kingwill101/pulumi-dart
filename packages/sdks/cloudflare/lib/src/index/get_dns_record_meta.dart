// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDnsRecordMeta({
  /// Whether this glue record is not served because a shallower NS delegation takes precedence over the deeper delegation that needs it. Present only when true; reachable glue carries only `isGlue`. See [Unreachable glue records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records#unreachable-glue-records).
  required final pulumi.Input<bool> deadGlue,

  /// Whether this A or AAAA record is glue for a subdomain NS delegation. See [Glue records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records#glue-records).
  required final pulumi.Input<bool> isGlue,

  /// IDs of the NS records that shadow this record. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  required final pulumi.Input<List<String>> shadowedBies,

  /// Number of records shadowed by this NS delegation. See [Shadowed records](https://developers.cloudflare.com/dns/manage-dns-records/reference/shadowed-records).
  required final pulumi.Input<int> shadowedRecordsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deadGlue': deadGlue,
      'isGlue': isGlue,
      'shadowedBies': shadowedBies,
      'shadowedRecordsCount': shadowedRecordsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deadGlue: pulumi.decodeInput(map['deadGlue'], pulumi.decodeBool),
      isGlue: pulumi.decodeInput(map['isGlue'], pulumi.decodeBool),
      shadowedBies: pulumi.decodeInput(
        map['shadowedBies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shadowedRecordsCount: pulumi.decodeInput(
        map['shadowedRecordsCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
