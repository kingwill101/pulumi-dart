// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smsvoicev2_phone_number_timeouts.dart';

/// Input properties used for looking up and filtering Smsvoicev2PhoneNumber resources.
class const Smsvoicev2PhoneNumberState({
  /// ARN of the phone number.
  final pulumi.Input<String?>? arn,

  /// Whether deletion protection is enabled. When `true`, the phone number cannot be deleted.
  final pulumi.Input<bool?>? deletionProtectionEnabled,

  /// Whether to disassociate the phone number from any pool it is associated with before destroying it.
  final pulumi.Input<bool?>? forceDisassociate,

  /// Two-character code, in ISO 3166-1 alpha-2 format, for the country or region.
  final pulumi.Input<String?>? isoCountryCode,

  /// Type of message. Valid values are `TRANSACTIONAL` for messages that are critical or time-sensitive and `PROMOTIONAL` for messages that aren’t critical or time-sensitive.
  final pulumi.Input<String?>? messageType,

  /// Monthly price, in US dollars, to lease the phone number.
  final pulumi.Input<String?>? monthlyLeasingPrice,

  /// Whether the origination identity can be used for text messages, voice calls or both. Valid values are `SMS` and `VOICE`.
  final pulumi.Input<List<String>?>? numberCapabilities,

  /// Type of phone number to request. Possible values are `LONG_CODE`, `TOLL_FREE`, `TEN_DLC`, or `SIMULATOR`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? numberType,

  /// Name of the opt-out list to associate with the phone number. If omitted, AWS assigns the `Default` opt-out list.
  final pulumi.Input<String?>? optOutListName,

  /// New phone number that was requested.
  final pulumi.Input<String?>? phoneNumber,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Use this field to attach your phone number for an external registration process.
  final pulumi.Input<String?>? registrationId,

  /// When set to `false` an end recipient sends a message that begins with HELP or STOP to one of your dedicated numbers, AWS End User Messaging SMS and Voice automatically replies with a customizable message and adds the end recipient to the opt-out list. When set to true you’re responsible for responding to HELP and STOP requests. You’re also responsible for tracking and honoring opt-out request.
  final pulumi.Input<bool?>? selfManagedOptOutsEnabled,

  /// Status of the phone number. Possible values are `PENDING`, `ACTIVE`, `ASSOCIATING`, `DISASSOCIATING`, and `DELETED`.
  final pulumi.Input<String?>? status,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<Smsvoicev2PhoneNumberTimeouts?>? timeouts,

  /// Configuration for two-way SMS. Specify an ARN to receive incoming SMS messages, or `connect.[region].amazonaws.com` (with `[region]` replaced by the AWS Region of the Amazon Connect instance) to set Amazon Connect as the inbound destination.
  final pulumi.Input<String?>? twoWayChannelArn,

  /// Whether two-way messaging is enabled. When `true`, you can receive incoming text messages from your end recipients. If omitted, AWS sets this to `false`.
  final pulumi.Input<bool?>? twoWayChannelEnabled,

  /// IAM Role ARN for a service to assume, to be able to post inbound SMS messages.
  final pulumi.Input<String?>? twoWayChannelRole,

  /// Whether to wait for the phone number to reach `ACTIVE` status before considering the resource created or updated. Defaults to `true`. Set to `false` for number types gated on carrier or registration approval (for example, `TEN_DLC`, `TOLL_FREE`, or any number submitted with `registrationId`), which can remain `PENDING` for days or weeks. When `false`, `pulumi up` returns once AWS accepts the phone number request; track activation with the `status` attribute.
  final pulumi.Input<bool?>? waitForActive,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deletionProtectionEnabled': ?deletionProtectionEnabled,
      'forceDisassociate': ?forceDisassociate,
      'isoCountryCode': ?isoCountryCode,
      'messageType': ?messageType,
      'monthlyLeasingPrice': ?monthlyLeasingPrice,
      'numberCapabilities': ?numberCapabilities,
      'numberType': ?numberType,
      'optOutListName': ?optOutListName,
      'phoneNumber': ?phoneNumber,
      'region': ?region,
      'registrationId': ?registrationId,
      'selfManagedOptOutsEnabled': ?selfManagedOptOutsEnabled,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            Smsvoicev2PhoneNumberTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'twoWayChannelArn': ?twoWayChannelArn,
      'twoWayChannelEnabled': ?twoWayChannelEnabled,
      'twoWayChannelRole': ?twoWayChannelRole,
      'waitForActive': ?waitForActive,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deletionProtectionEnabled: pulumi.decodeOptionalInput(
        map['deletionProtectionEnabled'],
        pulumi.decodeBool,
      ),
      forceDisassociate: pulumi.decodeOptionalInput(
        map['forceDisassociate'],
        pulumi.decodeBool,
      ),
      isoCountryCode: pulumi.decodeOptionalInput(
        map['isoCountryCode'],
        pulumi.decodeString,
      ),
      messageType: pulumi.decodeOptionalInput(
        map['messageType'],
        pulumi.decodeString,
      ),
      monthlyLeasingPrice: pulumi.decodeOptionalInput(
        map['monthlyLeasingPrice'],
        pulumi.decodeString,
      ),
      numberCapabilities: pulumi.decodeOptionalInput(
        map['numberCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numberType: pulumi.decodeOptionalInput(
        map['numberType'],
        pulumi.decodeString,
      ),
      optOutListName: pulumi.decodeOptionalInput(
        map['optOutListName'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      registrationId: pulumi.decodeOptionalInput(
        map['registrationId'],
        pulumi.decodeString,
      ),
      selfManagedOptOutsEnabled: pulumi.decodeOptionalInput(
        map['selfManagedOptOutsEnabled'],
        pulumi.decodeBool,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        Smsvoicev2PhoneNumberTimeouts.fromMap,
      ),
      twoWayChannelArn: pulumi.decodeOptionalInput(
        map['twoWayChannelArn'],
        pulumi.decodeString,
      ),
      twoWayChannelEnabled: pulumi.decodeOptionalInput(
        map['twoWayChannelEnabled'],
        pulumi.decodeBool,
      ),
      twoWayChannelRole: pulumi.decodeOptionalInput(
        map['twoWayChannelRole'],
        pulumi.decodeString,
      ),
      waitForActive: pulumi.decodeOptionalInput(
        map['waitForActive'],
        pulumi.decodeBool,
      ),
    );
  }
}
