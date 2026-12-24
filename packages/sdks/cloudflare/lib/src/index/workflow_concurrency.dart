// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowConcurrency({
  /// Maximum number of instances of this workflow that can run concurrently. Additional instances are queued and started as running instances complete. Must not exceed the account concurrency limit.
  final pulumi.Input<int?>? limit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limit': ?limit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeInt),
    );
  }
}
