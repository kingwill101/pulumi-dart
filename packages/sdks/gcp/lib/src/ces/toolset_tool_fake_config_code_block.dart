import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolsetToolFakeConfigCodeBlock({
  /// Python code which will be invoked in tool fake mode.
  required final pulumi.Input<String> pythonCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pythonCode': pythonCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pythonCode: pulumi.decodeInput(map['pythonCode'], pulumi.decodeString),
    );
  }
}
