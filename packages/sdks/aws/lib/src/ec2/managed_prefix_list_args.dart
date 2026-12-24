// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_prefix_list_entry.dart';

/// {@template pulumi_ec2_managed_prefix_list_managed_prefix_list_args_doc}
/// The set of arguments for ManagedPrefixList.
/// {@endtemplate}
/// {@macro pulumi_ec2_managed_prefix_list_managed_prefix_list_args_doc}
class const ManagedPrefixListArgs({
  /// Address family (`IPv4` or `IPv6`) of this prefix list.
  required final pulumi.Input<String> addressFamily,

  /// Configuration block for prefix list entry. Detailed below. Different entries may have overlapping CIDR blocks, but a particular CIDR should not be duplicated.
  final pulumi.Input<List<ManagedPrefixListEntry>?>? entries,

  /// Maximum number of entries that this prefix list can contain.
  required final pulumi.Input<int> maxEntries,

  /// Name of this resource. The name must not start with `com.amazonaws`.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': addressFamily,
      'entries':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedPrefixListEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedPrefixListEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxEntries': maxEntries,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedPrefixListEntry.fromMap),
      ),
      maxEntries: pulumi.decodeInput(map['maxEntries'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
