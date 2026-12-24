// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Support information for the content item.
class const MetadataSupportResponse({
  /// Email of support contact
  final pulumi.Input<String?>? email,

  /// Link for support help, like to support page to open a ticket etc.
  final pulumi.Input<String?>? link,

  /// Name of the support contact. Company or person.
  final pulumi.Input<String?>? name,

  /// Type of support for content item
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': ?email,
      'link': ?link,
      'name': ?name,
      'tier': tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      link: pulumi.decodeOptionalInput(map['link'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
