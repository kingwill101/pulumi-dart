// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StreamPublicDetails({
  final pulumi.Input<String?>? channelLink,
  final pulumi.Input<String?>? logo,
  final pulumi.Input<String?>? shareLink,
  final pulumi.Input<String?>? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelLink': ?channelLink,
      'logo': ?logo,
      'shareLink': ?shareLink,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelLink: pulumi.decodeOptionalInput(
        map['channelLink'],
        pulumi.decodeString,
      ),
      logo: pulumi.decodeOptionalInput(map['logo'], pulumi.decodeString),
      shareLink: pulumi.decodeOptionalInput(
        map['shareLink'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeOptionalInput(map['title'], pulumi.decodeString),
    );
  }
}
