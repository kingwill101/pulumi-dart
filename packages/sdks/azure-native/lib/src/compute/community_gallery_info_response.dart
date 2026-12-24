// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information of community gallery if current gallery is shared to community
class const CommunityGalleryInfoResponse({
  /// Contains info about whether community gallery sharing is enabled.
  required final pulumi.Input<bool> communityGalleryEnabled,

  /// End-user license agreement for community gallery image.
  final pulumi.Input<String?>? eula,

  /// The prefix of the gallery name that will be displayed publicly. Visible to all users.
  final pulumi.Input<String?>? publicNamePrefix,

  /// Community gallery public name list.
  required final pulumi.Input<List<String>> publicNames,

  /// Community gallery publisher support email. The email address of the publisher. Visible to all users.
  final pulumi.Input<String?>? publisherContact,

  /// The link to the publisher website. Visible to all users.
  final pulumi.Input<String?>? publisherUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'communityGalleryEnabled': communityGalleryEnabled,
      'eula': ?eula,
      'publicNamePrefix': ?publicNamePrefix,
      'publicNames': publicNames,
      'publisherContact': ?publisherContact,
      'publisherUri': ?publisherUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      communityGalleryEnabled: pulumi.decodeInput(
        map['communityGalleryEnabled'],
        pulumi.decodeBool,
      ),
      eula: pulumi.decodeOptionalInput(map['eula'], pulumi.decodeString),
      publicNamePrefix: pulumi.decodeOptionalInput(
        map['publicNamePrefix'],
        pulumi.decodeString,
      ),
      publicNames: pulumi.decodeInput(
        map['publicNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publisherContact: pulumi.decodeOptionalInput(
        map['publisherContact'],
        pulumi.decodeString,
      ),
      publisherUri: pulumi.decodeOptionalInput(
        map['publisherUri'],
        pulumi.decodeString,
      ),
    );
  }
}
