// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MetadataSupport({
  /// The email address of the support contact.
  final pulumi.Input<String?>? email,

  /// The link for support help.
  final pulumi.Input<String?>? link,

  /// The name of the support contact.
  final pulumi.Input<String?>? name,

  /// The type of support for content item. Possible values are `Microsoft`, `Partner` and `Community`.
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
