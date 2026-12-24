// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smsvoicev2_pool_timeouts.dart';

/// {@template pulumi_pinpoint_smsvoicev2_pool_smsvoicev2_pool_args_doc}
/// The set of arguments for Smsvoicev2Pool.
/// {@endtemplate}
/// {@macro pulumi_pinpoint_smsvoicev2_pool_smsvoicev2_pool_args_doc}
class const Smsvoicev2PoolArgs({
  /// Whether deletion protection is enabled. When `true`, the pool cannot be deleted.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Two-character code, in ISO 3166-1 alpha-2 format, for the country or region of the pool. Cannot be changed after creation.
  final pulumi.Input<String?>? isoCountryCode,

  /// Type of message. Valid values are `TRANSACTIONAL` and `PROMOTIONAL`. Cannot be changed after creation.
  required final pulumi.Input<String> messageType,

  /// Name of the opt-out list associated with the pool.
  final pulumi.Input<String?>? optOutListName,

  /// Set of origination identity ARNs (phone number ARNs or sender ID ARNs) associated with the pool. At least one identity is required at creation.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<String>> originationIdentities,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-options.html#cli-configure-options-region). Defaults to the region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether the pool relies on self-managed opt-out handling. When `false`, AWS auto-replies to HELP/STOP requests and manages the opt-out list.
  final pulumi.Input<bool?>? selfManagedOptOutsEnabled,

  /// Whether shared routes are enabled for the pool. When `true`, messages may use shared phone numbers or sender IDs in countries that allow it.
  final pulumi.Input<bool?>? sharedRoutesEnabled,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Smsvoicev2PoolTimeouts?>? timeouts,

  /// Destination for incoming messages. Specify an ARN to receive incoming messages, or `connect.[region].amazonaws.com` (with `[region]` replaced by the AWS Region of the Amazon Connect instance) to set Amazon Connect as the inbound destination.
  final pulumi.Input<String?>? twoWayChannelArn,

  /// ARN of the IAM role that End User Messaging SMS assumes to publish inbound messages to the two-way channel.
  final pulumi.Input<String?>? twoWayChannelRole,

  /// Whether inbound message reception is enabled for the pool. When `true`, `twoWayChannelArn` must be set.
  final pulumi.Input<bool?>? twoWayEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'isoCountryCode': ?isoCountryCode,
      'messageType': messageType,
      'optOutListName': ?optOutListName,
      'originationIdentities': originationIdentities,
      'region': ?region,
      'selfManagedOptOutsEnabled': ?selfManagedOptOutsEnabled,
      'sharedRoutesEnabled': ?sharedRoutesEnabled,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            Smsvoicev2PoolTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'twoWayChannelArn': ?twoWayChannelArn,
      'twoWayChannelRole': ?twoWayChannelRole,
      'twoWayEnabled': ?twoWayEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      isoCountryCode: pulumi.decodeOptionalInput(
        map['isoCountryCode'],
        pulumi.decodeString,
      ),
      messageType: pulumi.decodeInput(map['messageType'], pulumi.decodeString),
      optOutListName: pulumi.decodeOptionalInput(
        map['optOutListName'],
        pulumi.decodeString,
      ),
      originationIdentities: pulumi.decodeInput(
        map['originationIdentities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      selfManagedOptOutsEnabled: pulumi.decodeOptionalInput(
        map['selfManagedOptOutsEnabled'],
        pulumi.decodeBool,
      ),
      sharedRoutesEnabled: pulumi.decodeOptionalInput(
        map['sharedRoutesEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        Smsvoicev2PoolTimeouts.fromMap,
      ),
      twoWayChannelArn: pulumi.decodeOptionalInput(
        map['twoWayChannelArn'],
        pulumi.decodeString,
      ),
      twoWayChannelRole: pulumi.decodeOptionalInput(
        map['twoWayChannelRole'],
        pulumi.decodeString,
      ),
      twoWayEnabled: pulumi.decodeOptionalInput(
        map['twoWayEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
