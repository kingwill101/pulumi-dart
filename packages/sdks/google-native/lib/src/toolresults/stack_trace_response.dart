import 'package:pulumi/pulumi.dart' as pulumi;

/// A stacktrace.
class const StackTraceResponse({
  /// The stack trace message. Required
  required final pulumi.Input<String> exception,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exception': exception};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exception: pulumi.decodeInput(map['exception'], pulumi.decodeString),
    );
  }
}
