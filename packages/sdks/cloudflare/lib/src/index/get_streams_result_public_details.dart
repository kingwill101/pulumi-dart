// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetStreamsResultPublicDetails({
  required final pulumi.Input<String> channelLink,
  required final pulumi.Input<String> logo,
  required final pulumi.Input<int> mediaId,
  required final pulumi.Input<String> shareLink,
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelLink': channelLink,
      'logo': logo,
      'mediaId': mediaId,
      'shareLink': shareLink,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelLink: pulumi.decodeInput(map['channelLink'], pulumi.decodeString),
      logo: pulumi.decodeInput(map['logo'], pulumi.decodeString),
      mediaId: pulumi.decodeInput(map['mediaId'], pulumi.decodeInt),
      shareLink: pulumi.decodeInput(map['shareLink'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
