// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Ipv6PrefixSpecification
class const Ipv6PrefixSpecificationResponse({
  /// Property ipv6Prefix
  final pulumi.Input<String?>? ipv6Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv6Prefix': ?ipv6Prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6Prefix: pulumi.decodeOptionalInput(
        map['ipv6Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
