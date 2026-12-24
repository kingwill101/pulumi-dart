// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SparkJobScalaEntryResponse({
  /// [Required] Scala class name used as entry point.
  required final pulumi.Input<String> className,

  /// Expected value is 'SparkJobScalaEntry'.
  required final pulumi.Input<String> sparkJobEntryType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'className': className,
      'sparkJobEntryType': sparkJobEntryType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      className: pulumi.decodeInput(map['className'], pulumi.decodeString),
      sparkJobEntryType: pulumi.decodeInput(
        map['sparkJobEntryType'],
        pulumi.decodeString,
      ),
    );
  }
}
