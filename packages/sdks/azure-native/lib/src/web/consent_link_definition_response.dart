// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A consent link
class const ConsentLinkDefinitionResponse({
  /// Display name of the parameter in the connection provider's OAuth settings
  final pulumi.Input<String?>? displayName,

  /// URI for first party login
  final pulumi.Input<String?>? firstPartyLoginUri,

  /// URI for the consent link
  final pulumi.Input<String?>? link,

  /// Status of the link
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'firstPartyLoginUri': ?firstPartyLoginUri,
      'link': ?link,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      firstPartyLoginUri: pulumi.decodeOptionalInput(
        map['firstPartyLoginUri'],
        pulumi.decodeString,
      ),
      link: pulumi.decodeOptionalInput(map['link'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
