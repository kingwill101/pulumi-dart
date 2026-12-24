// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PrefixListAssociation resources.
class const PrefixListAssociationState({
  /// ID of the core network to associate the prefix list with.
  final pulumi.Input<String?>? coreNetworkId,

  /// Alias for the prefix list association. This alias can be used to reference the prefix list in the core network policy document. Must start with a letter, be less than 64 characters long, and may only include letters and numbers.
  final pulumi.Input<String?>? prefixListAlias,

  /// ARN of the EC2 managed prefix list to associate with the core network.
  final pulumi.Input<String?>? prefixListArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'coreNetworkId': ?coreNetworkId,
      'prefixListAlias': ?prefixListAlias,
      'prefixListArn': ?prefixListArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      coreNetworkId: pulumi.decodeOptionalInput(
        map['coreNetworkId'],
        pulumi.decodeString,
      ),
      prefixListAlias: pulumi.decodeOptionalInput(
        map['prefixListAlias'],
        pulumi.decodeString,
      ),
      prefixListArn: pulumi.decodeOptionalInput(
        map['prefixListArn'],
        pulumi.decodeString,
      ),
    );
  }
}
