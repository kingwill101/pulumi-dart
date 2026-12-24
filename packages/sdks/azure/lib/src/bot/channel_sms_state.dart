// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ChannelSms resources.
class const ChannelSmsState({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? botName,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The phone number for the SMS Channel.
  final pulumi.Input<String?>? phoneNumber,

  /// The name of the resource group where the SMS Channel should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The account security identifier (SID) for the SMS Channel.
  final pulumi.Input<String?>? smsChannelAccountSecurityId,

  /// The authorization token for the SMS Channel.
  final pulumi.Input<String?>? smsChannelAuthToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': ?botName,
      'location': ?location,
      'phoneNumber': ?phoneNumber,
      'resourceGroupName': ?resourceGroupName,
      'smsChannelAccountSecurityId': ?smsChannelAccountSecurityId,
      'smsChannelAuthToken': ?smsChannelAuthToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeOptionalInput(map['botName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      phoneNumber: pulumi.decodeOptionalInput(
        map['phoneNumber'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      smsChannelAccountSecurityId: pulumi.decodeOptionalInput(
        map['smsChannelAccountSecurityId'],
        pulumi.decodeString,
      ),
      smsChannelAuthToken: pulumi.decodeOptionalInput(
        map['smsChannelAuthToken'],
        pulumi.decodeString,
      ),
    );
  }
}
