// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PatchGroup resources.
class const PatchGroupState({
  /// The ID of the patch baseline to register the patch group with.
  final pulumi.Input<String?>? baselineId,

  /// The name of the patch group that should be registered with the patch baseline.
  final pulumi.Input<String?>? patchGroup,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baselineId': ?baselineId,
      'patchGroup': ?patchGroup,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baselineId: pulumi.decodeOptionalInput(
        map['baselineId'],
        pulumi.decodeString,
      ),
      patchGroup: pulumi.decodeOptionalInput(
        map['patchGroup'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
