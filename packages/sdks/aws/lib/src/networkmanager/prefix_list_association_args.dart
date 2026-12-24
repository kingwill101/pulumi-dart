// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networkmanager_prefix_list_association_prefix_list_association_args_doc}
/// The set of arguments for PrefixListAssociation.
/// {@endtemplate}
/// {@macro pulumi_networkmanager_prefix_list_association_prefix_list_association_args_doc}
class const PrefixListAssociationArgs({
  /// ID of the core network to associate the prefix list with.
  required final pulumi.Input<String> coreNetworkId,

  /// Alias for the prefix list association. This alias can be used to reference the prefix list in the core network policy document. Must start with a letter, be less than 64 characters long, and may only include letters and numbers.
  required final pulumi.Input<String> prefixListAlias,

  /// ARN of the EC2 managed prefix list to associate with the core network.
  required final pulumi.Input<String> prefixListArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': coreNetworkId,
      'prefixListAlias': prefixListAlias,
      'prefixListArn': prefixListArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      prefixListAlias: pulumi.decodeInput(
        map['prefixListAlias'],
        pulumi.decodeString,
      ),
      prefixListArn: pulumi.decodeInput(
        map['prefixListArn'],
        pulumi.decodeString,
      ),
    );
  }
}
