// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The API general information.
class const ApiResourceGeneralInformationResponse({
  /// The description.
  final pulumi.Input<String?>? description,

  /// The display name.
  final pulumi.Input<String?>? displayName,

  /// The icon url.
  final pulumi.Input<String?>? iconUrl,

  /// The release tag.
  final pulumi.Input<String?>? releaseTag,

  /// The terms of use url.
  final pulumi.Input<String?>? termsOfUseUrl,

  /// The tier.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'iconUrl': ?iconUrl,
      'releaseTag': ?releaseTag,
      'termsOfUseUrl': ?termsOfUseUrl,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      iconUrl: pulumi.decodeOptionalInput(map['iconUrl'], pulumi.decodeString),
      releaseTag: pulumi.decodeOptionalInput(
        map['releaseTag'],
        pulumi.decodeString,
      ),
      termsOfUseUrl: pulumi.decodeOptionalInput(
        map['termsOfUseUrl'],
        pulumi.decodeString,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
