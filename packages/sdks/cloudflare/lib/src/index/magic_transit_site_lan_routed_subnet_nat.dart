// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MagicTransitSiteLanRoutedSubnetNat({
  /// A valid CIDR notation representing an IP range.
  final pulumi.Input<String?>? staticPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'staticPrefix': ?staticPrefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      staticPrefix: pulumi.decodeOptionalInput(
        map['staticPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
