// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_facebook_page.dart';

/// Input properties used for looking up and filtering ChannelFacebook resources.
class const ChannelFacebookState({
  /// The name of the Bot Resource this channel will be associated with. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? botName,

  /// The Facebook Application ID for the Facebook Channel.
  final pulumi.Input<String?>? facebookApplicationId,

  /// The Facebook Application Secret for the Facebook Channel.
  final pulumi.Input<String?>? facebookApplicationSecret,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// One or more `page` blocks as defined below.
  final pulumi.Input<List<ChannelFacebookPage>?>? pages,

  /// The name of the resource group where the Facebook Channel should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'botName': ?botName,
      'facebookApplicationId': ?facebookApplicationId,
      'facebookApplicationSecret': ?facebookApplicationSecret,
      'location': ?location,
      'pages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ChannelFacebookPage>,
            List<Map<String, dynamic>>
          >(
            pages,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelFacebookPage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      botName: pulumi.decodeOptionalInput(map['botName'], pulumi.decodeString),
      facebookApplicationId: pulumi.decodeOptionalInput(
        map['facebookApplicationId'],
        pulumi.decodeString,
      ),
      facebookApplicationSecret: pulumi.decodeOptionalInput(
        map['facebookApplicationSecret'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      pages: pulumi.decodeOptionalInput(
        map['pages'],
        (value) => pulumi.decodeObjectList(value, ChannelFacebookPage.fromMap),
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
