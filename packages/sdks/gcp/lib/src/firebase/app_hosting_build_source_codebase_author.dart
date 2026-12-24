// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingBuildSourceCodebaseAuthor({
  /// Human-readable name. 63 character limit.
  final pulumi.Input<String?>? displayName,

  /// The 'email' field in a Git user's git.config, if available.
  final pulumi.Input<String?>? email,

  /// The URI of an image file associated with the user's account in an
  /// external source control provider, if available.
  final pulumi.Input<String?>? imageUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'email': ?email,
      'imageUri': ?imageUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      imageUri: pulumi.decodeOptionalInput(
        map['imageUri'],
        pulumi.decodeString,
      ),
    );
  }
}
