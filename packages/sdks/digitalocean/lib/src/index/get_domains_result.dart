// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domains_domain.dart';
import 'get_domains_filter.dart';
import 'get_domains_sort.dart';

/// Result data returned by getDomains.
class const GetDomainsResult({
  /// A list of domains satisfying any `filter` and `sort` criteria. Each domain has the following attributes:
  final List<GetDomainsDomain>? domains,
  final List<GetDomainsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetDomainsSort>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains': ?switch (domains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainsDomain, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'sorts': ?switch (sorts) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainsSort, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeObjectList(value, GetDomainsDomain.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetDomainsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      sorts: pulumi.decodeOptional(
        map['sorts'],
        (value) => pulumi.decodeObjectList(value, GetDomainsSort.fromMap),
      ),
    );
  }
}
