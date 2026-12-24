// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Virtual Appliance Sku Properties.
class const BreakOutCategoryPoliciesResponse({
  /// Flag to control breakout of o365 allow category.
  final pulumi.Input<bool?>? allow,

  /// Flag to control breakout of o365 default category.
  final pulumi.Input<bool?>? default_,

  /// Flag to control breakout of o365 optimize category.
  final pulumi.Input<bool?>? optimize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allow': ?allow,
      'default': ?default_,
      'optimize': ?optimize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalInput(map['allow'], pulumi.decodeBool),
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeBool),
      optimize: pulumi.decodeOptionalInput(map['optimize'], pulumi.decodeBool),
    );
  }
}
