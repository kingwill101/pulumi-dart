// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationJobPostgresHomogeneousConfig({
  /// Whether the migration uses native logical replication.
  required final pulumi.Input<bool> isNativeLogical,

  /// Maximum number of additional subscriptions to use for the migration job.
  final pulumi.Input<int?>? maxAdditionalSubscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isNativeLogical': isNativeLogical,
      'maxAdditionalSubscriptions': ?maxAdditionalSubscriptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isNativeLogical: pulumi.decodeInput(
        map['isNativeLogical'],
        pulumi.decodeBool,
      ),
      maxAdditionalSubscriptions: pulumi.decodeOptionalInput(
        map['maxAdditionalSubscriptions'],
        pulumi.decodeInt,
      ),
    );
  }
}
