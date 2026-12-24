import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineBufferOptions({
  /// Whether persistent buffering should be enabled.
  required final pulumi.Input<bool> persistentBufferEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'persistentBufferEnabled': persistentBufferEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      persistentBufferEnabled: pulumi.decodeInput(
        map['persistentBufferEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
