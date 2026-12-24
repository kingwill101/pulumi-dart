// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Trust resources.
class const TrustState({
  /// Set of IPv4 addresses for the DNS server associated with the remote Directory.
  /// Can contain between 1 and 4 values.
  final pulumi.Input<List<String>?>? conditionalForwarderIpAddrs,

  /// Date and time when the Trust was created.
  final pulumi.Input<String?>? createdDateTime,

  /// Whether to delete the conditional forwarder when deleting the Trust relationship.
  final pulumi.Input<bool?>? deleteAssociatedConditionalForwarder,

  /// ID of the Directory.
  final pulumi.Input<String?>? directoryId,

  /// Date and time when the Trust was last updated.
  final pulumi.Input<String?>? lastUpdatedDateTime,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Fully qualified domain name of the remote Directory.
  final pulumi.Input<String?>? remoteDomainName,

  /// Whether to enable selective authentication.
  /// Valid values are `Enabled` and `Disabled`.
  /// Default value is `Disabled`.
  final pulumi.Input<String?>? selectiveAuth,

  /// Date and time when the Trust state in `trustState` was last updated.
  final pulumi.Input<String?>? stateLastUpdatedDateTime,

  /// The direction of the Trust relationship.
  /// Valid values are `One-Way: Outgoing`, `One-Way: Incoming`, and `Two-Way`.
  final pulumi.Input<String?>? trustDirection,

  /// Password for the Trust.
  /// Does not need to match the passwords for either Directory.
  /// Can contain upper- and lower-case letters, numbers, and punctuation characters.
  /// May be up to 128 characters long.
  final pulumi.Input<String?>? trustPassword,

  /// State of the Trust relationship.
  /// One of `Created`, `VerifyFailed`,`Verified`, `UpdateFailed`,`Updated`,`Deleted`, or `Failed`.
  final pulumi.Input<String?>? trustState,

  /// Reason for the Trust state set in `trustState`.
  final pulumi.Input<String?>? trustStateReason,

  /// Type of the Trust relationship.
  /// Valid values are `Forest` and `External`.
  /// Default value is `Forest`.
  final pulumi.Input<String?>? trustType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditionalForwarderIpAddrs': ?conditionalForwarderIpAddrs,
      'createdDateTime': ?createdDateTime,
      'deleteAssociatedConditionalForwarder':
          ?deleteAssociatedConditionalForwarder,
      'directoryId': ?directoryId,
      'lastUpdatedDateTime': ?lastUpdatedDateTime,
      'region': ?region,
      'remoteDomainName': ?remoteDomainName,
      'selectiveAuth': ?selectiveAuth,
      'stateLastUpdatedDateTime': ?stateLastUpdatedDateTime,
      'trustDirection': ?trustDirection,
      'trustPassword': ?trustPassword,
      'trustState': ?trustState,
      'trustStateReason': ?trustStateReason,
      'trustType': ?trustType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditionalForwarderIpAddrs: pulumi.decodeOptionalInput(
        map['conditionalForwarderIpAddrs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdDateTime: pulumi.decodeOptionalInput(
        map['createdDateTime'],
        pulumi.decodeString,
      ),
      deleteAssociatedConditionalForwarder: pulumi.decodeOptionalInput(
        map['deleteAssociatedConditionalForwarder'],
        pulumi.decodeBool,
      ),
      directoryId: pulumi.decodeOptionalInput(
        map['directoryId'],
        pulumi.decodeString,
      ),
      lastUpdatedDateTime: pulumi.decodeOptionalInput(
        map['lastUpdatedDateTime'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      remoteDomainName: pulumi.decodeOptionalInput(
        map['remoteDomainName'],
        pulumi.decodeString,
      ),
      selectiveAuth: pulumi.decodeOptionalInput(
        map['selectiveAuth'],
        pulumi.decodeString,
      ),
      stateLastUpdatedDateTime: pulumi.decodeOptionalInput(
        map['stateLastUpdatedDateTime'],
        pulumi.decodeString,
      ),
      trustDirection: pulumi.decodeOptionalInput(
        map['trustDirection'],
        pulumi.decodeString,
      ),
      trustPassword: pulumi.decodeOptionalInput(
        map['trustPassword'],
        pulumi.decodeString,
      ),
      trustState: pulumi.decodeOptionalInput(
        map['trustState'],
        pulumi.decodeString,
      ),
      trustStateReason: pulumi.decodeOptionalInput(
        map['trustStateReason'],
        pulumi.decodeString,
      ),
      trustType: pulumi.decodeOptionalInput(
        map['trustType'],
        pulumi.decodeString,
      ),
    );
  }
}
