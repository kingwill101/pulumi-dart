// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainMatchingAutoMergingConflictResolution({
  /// How the auto-merging process should resolve conflicts between different profiles. Valid values are `RECENCY` and `SOURCE`
  required final pulumi.Input<String> conflictResolvingModel,

  /// The `ObjectType` name that is used to resolve profile merging conflicts when choosing `SOURCE` as the `ConflictResolvingModel`.
  final pulumi.Input<String?>? sourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conflictResolvingModel': conflictResolvingModel,
      'sourceName': ?sourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conflictResolvingModel: pulumi.decodeInput(
        map['conflictResolvingModel'],
        pulumi.decodeString,
      ),
      sourceName: pulumi.decodeOptionalInput(
        map['sourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
