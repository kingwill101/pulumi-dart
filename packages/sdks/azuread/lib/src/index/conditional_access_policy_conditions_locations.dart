// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConditionalAccessPolicyConditionsLocations({
  /// A list of location IDs excluded from scope of policy. Can also be set to `AllTrusted`.
  final pulumi.Input<List<String>?>? excludedLocations,

  /// A list of location IDs in scope of policy unless explicitly excluded. Can also be set to `All`, or `AllTrusted`.
  required final pulumi.Input<List<String>> includedLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedLocations': ?excludedLocations,
      'includedLocations': includedLocations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedLocations: pulumi.decodeOptionalInput(
        map['excludedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedLocations: pulumi.decodeInput(
        map['includedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
