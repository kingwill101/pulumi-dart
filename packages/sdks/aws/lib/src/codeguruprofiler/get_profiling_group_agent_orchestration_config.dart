import 'package:pulumi/pulumi.dart' as pulumi;

class const GetProfilingGroupAgentOrchestrationConfig({
  required final pulumi.Input<bool> profilingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profilingEnabled': profilingEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profilingEnabled: pulumi.decodeInput(
        map['profilingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
