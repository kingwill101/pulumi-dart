import 'package:pulumi/pulumi.dart' as pulumi;

/// details of validation failure
class const HciValidationFailureDetailResponse({
  /// Exception details while installing extension.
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
