// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A stacktrace.
class const StackTrace({
  /// The stack trace message. Required
  final pulumi.Input<String?>? exception,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exception': ?exception};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exception: pulumi.decodeOptionalInput(
        map['exception'],
        pulumi.decodeString,
      ),
    );
  }
}
