// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputParallelism({
  /// Number of in-application streams to create.
  final pulumi.Input<int?>? count,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
    );
  }
}
