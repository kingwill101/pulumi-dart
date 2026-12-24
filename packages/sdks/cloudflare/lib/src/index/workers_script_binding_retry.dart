// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptBindingRetry({
  /// Maximum number of retries after the initial request, not the total number of attempts. Defaults to 4. Zero disables retries.
  final pulumi.Input<int?>? maxAttempts,

  /// Retry timeout in milliseconds, measured from the start of the call. No retry starts after it expires, and a retry still running when it expires is cancelled. This is not a request timeout; it does not limit the initial request, which is still subject to any timeouts set by your Worker. Defaults to 10000.
  final pulumi.Input<int?>? timeoutMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxAttempts': ?maxAttempts,
      'timeoutMs': ?timeoutMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAttempts: pulumi.decodeOptionalInput(
        map['maxAttempts'],
        pulumi.decodeInt,
      ),
      timeoutMs: pulumi.decodeOptionalInput(map['timeoutMs'], pulumi.decodeInt),
    );
  }
}
