// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_prefix_list_entry.dart';

/// Input properties used for looking up and filtering ManagedPrefixList resources.
class const ManagedPrefixListState({
  /// Address family (`IPv4` or `IPv6`) of this prefix list.
  final pulumi.Input<String?>? addressFamily,

  /// ARN of the prefix list.
  final pulumi.Input<String?>? arn,

  /// Configuration block for prefix list entry. Detailed below. Different entries may have overlapping CIDR blocks, but a particular CIDR should not be duplicated.
  final pulumi.Input<List<ManagedPrefixListEntry>?>? entries,

  /// Maximum number of entries that this prefix list can contain.
  final pulumi.Input<int?>? maxEntries,

  /// Name of this resource. The name must not start with `com.amazonaws`.
  final pulumi.Input<String?>? name,

  /// ID of the AWS account that owns this prefix list.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to this resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Latest version of this prefix list.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressFamily': ?addressFamily,
      'arn': ?arn,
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
      'maxEntries': ?maxEntries,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressFamily: pulumi.decodeOptionalInput(
        map['addressFamily'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      entries: pulumi.decodeOptionalInput(
        map['entries'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedPrefixListEntry.fromMap),
      ),
      maxEntries: pulumi.decodeOptionalInput(
        map['maxEntries'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
