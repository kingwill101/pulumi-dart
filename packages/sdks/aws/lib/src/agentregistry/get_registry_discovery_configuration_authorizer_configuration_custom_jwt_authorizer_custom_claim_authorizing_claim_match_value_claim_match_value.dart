// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegistryDiscoveryConfigurationAuthorizerConfigurationCustomJwtAuthorizerCustomClaimAuthorizingClaimMatchValueClaimMatchValue({
  /// Single string value to match.
  required final pulumi.Input<String> matchValueString,

  /// Set of string values to match.
  required final pulumi.Input<List<String>> matchValueStringLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchValueString': matchValueString,
      'matchValueStringLists': matchValueStringLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchValueString: pulumi.decodeInput(
        map['matchValueString'],
        pulumi.decodeString,
      ),
      matchValueStringLists: pulumi.decodeInput(
        map['matchValueStringLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
