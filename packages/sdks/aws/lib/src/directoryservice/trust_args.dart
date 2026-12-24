// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservice_trust_trust_args_doc}
/// The set of arguments for Trust.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_trust_trust_args_doc}
class const TrustArgs({
  /// Set of IPv4 addresses for the DNS server associated with the remote Directory.
  /// Can contain between 1 and 4 values.
  final pulumi.Input<List<String>?>? conditionalForwarderIpAddrs,

  /// Whether to delete the conditional forwarder when deleting the Trust relationship.
  final pulumi.Input<bool?>? deleteAssociatedConditionalForwarder,

  /// ID of the Directory.
  required final pulumi.Input<String> directoryId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Fully qualified domain name of the remote Directory.
  required final pulumi.Input<String> remoteDomainName,

  /// Whether to enable selective authentication.
  /// Valid values are `Enabled` and `Disabled`.
  /// Default value is `Disabled`.
  final pulumi.Input<String?>? selectiveAuth,

  /// The direction of the Trust relationship.
  /// Valid values are `One-Way: Outgoing`, `One-Way: Incoming`, and `Two-Way`.
  required final pulumi.Input<String> trustDirection,

  /// Password for the Trust.
  /// Does not need to match the passwords for either Directory.
  /// Can contain upper- and lower-case letters, numbers, and punctuation characters.
  /// May be up to 128 characters long.
  required final pulumi.Input<String> trustPassword,

  /// Type of the Trust relationship.
  /// Valid values are `Forest` and `External`.
  /// Default value is `Forest`.
  final pulumi.Input<String?>? trustType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalForwarderIpAddrs': ?conditionalForwarderIpAddrs,
      'deleteAssociatedConditionalForwarder':
          ?deleteAssociatedConditionalForwarder,
      'directoryId': directoryId,
      'region': ?region,
      'remoteDomainName': remoteDomainName,
      'selectiveAuth': ?selectiveAuth,
      'trustDirection': trustDirection,
      'trustPassword': trustPassword,
      'trustType': ?trustType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalForwarderIpAddrs: pulumi.decodeOptionalInput(
        map['conditionalForwarderIpAddrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deleteAssociatedConditionalForwarder: pulumi.decodeOptionalInput(
        map['deleteAssociatedConditionalForwarder'],
        pulumi.decodeBool,
      ),
      directoryId: pulumi.decodeInput(map['directoryId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteDomainName: pulumi.decodeInput(
        map['remoteDomainName'],
        pulumi.decodeString,
      ),
      selectiveAuth: pulumi.decodeOptionalInput(
        map['selectiveAuth'],
        pulumi.decodeString,
      ),
      trustDirection: pulumi.decodeInput(
        map['trustDirection'],
        pulumi.decodeString,
      ),
      trustPassword: pulumi.decodeInput(
        map['trustPassword'],
        pulumi.decodeString,
      ),
      trustType: pulumi.decodeOptionalInput(
        map['trustType'],
        pulumi.decodeString,
      ),
    );
  }
}
