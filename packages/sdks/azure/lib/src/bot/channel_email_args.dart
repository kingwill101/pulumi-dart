// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_bot_channel_email_channel_email_args_doc}
/// The set of arguments for ChannelEmail.
/// {@endtemplate}
/// {@macro pulumi_bot_channel_email_channel_email_args_doc}
class const ChannelEmailArgs({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> botName,

  /// The email address that the Bot will authenticate with.
  required final pulumi.Input<String> emailAddress,

  /// The email password that the Bot will authenticate with.
  final pulumi.Input<String?>? emailPassword,

  /// The supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The magic code used to set up OAUTH authentication.
  final pulumi.Input<String?>? magicCode,

  /// The name of the resource group in which to create the Bot Channel. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': botName,
      'emailAddress': emailAddress,
      'emailPassword': ?emailPassword,
      'location': ?location,
      'magicCode': ?magicCode,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeInput(map['botName'], pulumi.decodeString),
      emailAddress: pulumi.decodeInput(
        map['emailAddress'],
        pulumi.decodeString,
      ),
      emailPassword: pulumi.decodeOptionalInput(
        map['emailPassword'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      magicCode: pulumi.decodeOptionalInput(
        map['magicCode'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
