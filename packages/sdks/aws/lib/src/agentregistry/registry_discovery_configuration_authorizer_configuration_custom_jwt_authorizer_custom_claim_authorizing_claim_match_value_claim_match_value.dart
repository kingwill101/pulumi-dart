// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValueClaimMatchValue({
  /// Single string value to match. Must contain only letters, numbers, and the characters `_`, `.`, `-`, `:`.
  final pulumi.Input<String?>? matchValueString,

  /// Set of string values to match. Each value must contain only letters, numbers, and the characters `_`, `.`, `-`, `:`.
  final pulumi.Input<List<String>?>? matchValueStringLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValueString': ?matchValueString,
      'matchValueStringLists': ?matchValueStringLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValueString: pulumi.decodeOptionalInput(
        map['matchValueString'],
        pulumi.decodeString,
      ),
      matchValueStringLists: pulumi.decodeOptionalInput(
        map['matchValueStringLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
