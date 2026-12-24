// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConditionalAccessPolicyConditionsPlatforms({
  /// A list of platforms explicitly excluded from the policy. Possible values are: `all`, `android`, `iOS`, `linux`, `macOS`, `windows`, `windowsPhone` or `unknownFutureValue`.
  final pulumi.Input<List<String>?>? excludedPlatforms,

  /// A list of platforms the policy applies to, unless explicitly excluded. Possible values are: `all`, `android`, `iOS`, `linux`, `macOS`, `windows`, `windowsPhone` or `unknownFutureValue`.
  required final pulumi.Input<List<String>> includedPlatforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludedPlatforms': ?excludedPlatforms,
      'includedPlatforms': includedPlatforms,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludedPlatforms: pulumi.decodeOptionalInput(
        map['excludedPlatforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedPlatforms: pulumi.decodeInput(
        map['includedPlatforms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
