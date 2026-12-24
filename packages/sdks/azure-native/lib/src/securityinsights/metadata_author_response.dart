// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Publisher or creator of the content item.
class const MetadataAuthorResponse({
  /// Email of author contact
  final pulumi.Input<String?>? email,

  /// Link for author/vendor page
  final pulumi.Input<String?>? link,

  /// Name of the author. Company or person.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'email': ?email, 'link': ?link, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      link: pulumi.decodeOptionalInput(map['link'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
