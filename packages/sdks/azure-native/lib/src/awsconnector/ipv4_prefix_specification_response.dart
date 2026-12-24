// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of Ipv4PrefixSpecification
class const Ipv4PrefixSpecificationResponse({
  /// Property ipv4Prefix
  final pulumi.Input<String?>? ipv4Prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv4Prefix': ?ipv4Prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4Prefix: pulumi.decodeOptionalInput(
        map['ipv4Prefix'],
        pulumi.decodeString,
      ),
    );
  }
}
