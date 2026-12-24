// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domains_domain.dart';

/// Result data returned by getDomains.
class const GetDomainsResult({
  /// Whether the DNS for the domain is managed by Microsoft 365.
  final bool? adminManaged,

  /// A list of tenant domains. Each `domain` object provides the attributes documented below.
  final List<GetDomainsDomain>? domains,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? includeUnverified,
  final bool? onlyDefault,
  final bool? onlyInitial,
  final bool? onlyRoot,
  final List<String>? supportsServices,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminManaged': ?adminManaged,
      'domains': ?switch (domains) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDomainsDomain, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'includeUnverified': ?includeUnverified,
      'onlyDefault': ?onlyDefault,
      'onlyInitial': ?onlyInitial,
      'onlyRoot': ?onlyRoot,
      'supportsServices': ?supportsServices,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminManaged: pulumi.decodeOptional(
        map['adminManaged'],
        pulumi.decodeBool,
      ),
      domains: pulumi.decodeOptional(
        map['domains'],
        (value) => pulumi.decodeObjectList(value, GetDomainsDomain.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includeUnverified: pulumi.decodeOptional(
        map['includeUnverified'],
        pulumi.decodeBool,
      ),
      onlyDefault: pulumi.decodeOptional(map['onlyDefault'], pulumi.decodeBool),
      onlyInitial: pulumi.decodeOptional(map['onlyInitial'], pulumi.decodeBool),
      onlyRoot: pulumi.decodeOptional(map['onlyRoot'], pulumi.decodeBool),
      supportsServices: pulumi.decodeOptional(
        map['supportsServices'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
