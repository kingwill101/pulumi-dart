// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_entry.dart';

/// Initial values for an education qualification rule. Per-domain entries (`domainNames` + `tenantId`) are used to populate the rule when the assessment is created.
class const EduInitialValue({
  /// Per-domain entries to use when populating the education qualification rule. Only `domainNames` and `tenantId` are read from this payload; `state` and `error` on each entry are populated by the service.
  required final pulumi.Input<List<DomainEntry>> domains,

  /// The kind of rule. Additional kinds may be added in future API versions.
  /// Expected value is 'eduQualification'.
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          pulumi.Input.mapInputValue<
            List<DomainEntry>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<DomainEntry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'kind': kind,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) => pulumi.decodeObjectList(value, DomainEntry.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
