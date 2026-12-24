// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CrawlerSchemaChangePolicy({
  /// Deletion behavior when the crawler finds a deleted object. Valid values: `LOG`, `DELETE_FROM_DATABASE`, or `DEPRECATE_IN_DATABASE`. Defaults to `DEPRECATE_IN_DATABASE`.
  final pulumi.Input<String?>? deleteBehavior,

  /// Update behavior when the crawler finds a changed schema. Valid values: `LOG` or `UPDATE_IN_DATABASE`. Defaults to `UPDATE_IN_DATABASE`.
  final pulumi.Input<String?>? updateBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteBehavior': ?deleteBehavior,
      'updateBehavior': ?updateBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteBehavior: pulumi.decodeOptionalInput(
        map['deleteBehavior'],
        pulumi.decodeString,
      ),
      updateBehavior: pulumi.decodeOptionalInput(
        map['updateBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
