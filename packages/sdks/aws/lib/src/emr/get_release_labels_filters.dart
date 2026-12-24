// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReleaseLabelsFilters({
  /// Optional release label application filter. For example, `Spark@2.1.0` or `Spark`.
  final pulumi.Input<String?>? application,

  /// Optional release label version prefix filter. For example, `emr-5`.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'application': ?application, 'prefix': ?prefix};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      application: pulumi.decodeOptionalInput(
        map['application'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
