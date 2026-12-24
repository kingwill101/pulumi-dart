// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ClaimsMappingPolicy resources.
class const ClaimsMappingPolicyState({
  /// The claims mapping policy. This is a JSON formatted string, for which the `jsonencode()` function can be used.
  final pulumi.Input<List<String>?>? definitions,

  /// The display name for this Claims Mapping Policy.
  final pulumi.Input<String?>? displayName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitions': ?definitions,
      'displayName': ?displayName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitions: pulumi.decodeOptionalInput(
        map['definitions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
    );
  }
}
