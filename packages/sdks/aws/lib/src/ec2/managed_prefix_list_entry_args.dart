// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_managed_prefix_list_entry_managed_prefix_list_entry_args_doc}
/// The set of arguments for ManagedPrefixListEntry.
/// {@endtemplate}
/// {@macro pulumi_ec2_managed_prefix_list_entry_managed_prefix_list_entry_args_doc}
class const ManagedPrefixListEntryArgs({
  /// CIDR block of this entry.
  required final pulumi.Input<String> cidr,

  /// Description of this entry. Please note that due to API limitations, updating only the description of an entry will require recreating the entry.
  final pulumi.Input<String?>? description,

  /// The ID of the prefix list.
  required final pulumi.Input<String> prefixListId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'description': ?description,
      'prefixListId': prefixListId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      prefixListId: pulumi.decodeInput(
        map['prefixListId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
