// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_prefix_list_entry.dart';
import 'get_managed_prefix_list_filter.dart';

/// Result data returned by getManagedPrefixList.
class const GetManagedPrefixListResult({
  /// Address family of the prefix list. Valid values are `IPv4` and `IPv6`.
  final String? addressFamily,

  /// ARN of the selected prefix list.
  final String? arn,

  /// Set of entries in this prefix list. Each entry is an object with `cidr` and `description`.
  final List<GetManagedPrefixListEntry>? entries,
  final List<GetManagedPrefixListFilter>? filters,

  /// ID of the selected prefix list.
  final String? id,

  /// When then prefix list is managed, the maximum number of entries it supports, or null otherwise.
  final int? maxEntries,

  /// Name of the selected prefix list.
  final String? name,

  /// Account ID of the owner of a customer-managed prefix list, or `AWS` otherwise.
  final String? ownerId,
  final String? region,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,
  final int? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': ?addressFamily,
      'arn': ?arn,
      'entries': ?switch (entries) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedPrefixListEntry,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedPrefixListFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'maxEntries': ?maxEntries,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptional(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      entries: pulumi.decodeOptional(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, GetManagedPrefixListEntry.fromMap),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetManagedPrefixListFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maxEntries: pulumi.decodeOptional(map['maxEntries'], pulumi.decodeInt),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeInt),
    );
  }
}
