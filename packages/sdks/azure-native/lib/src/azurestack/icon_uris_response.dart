// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Links to product icons.
class const IconUrisResponse({
  /// URI to hero icon.
  final pulumi.Input<String?>? hero,

  /// URI to large icon.
  final pulumi.Input<String?>? large,

  /// URI to medium icon.
  final pulumi.Input<String?>? medium,

  /// URI to small icon.
  final pulumi.Input<String?>? small,

  /// URI to wide icon.
  final pulumi.Input<String?>? wide,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hero': ?hero,
      'large': ?large,
      'medium': ?medium,
      'small': ?small,
      'wide': ?wide,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hero: pulumi.decodeOptionalInput(map['hero'], pulumi.decodeString),
      large: pulumi.decodeOptionalInput(map['large'], pulumi.decodeString),
      medium: pulumi.decodeOptionalInput(map['medium'], pulumi.decodeString),
      small: pulumi.decodeOptionalInput(map['small'], pulumi.decodeString),
      wide: pulumi.decodeOptionalInput(map['wide'], pulumi.decodeString),
    );
  }
}
