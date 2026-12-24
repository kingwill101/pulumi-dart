// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiPersistentResourceResourceRuntimeSpecServiceAccountSpec({
  /// If true, custom user-managed service account is enforced to run any
  /// workloads (for example, Vertex Jobs) on the resource.
  /// Otherwise, uses the [Vertex AI Custom Code Service
  /// Agent](https://cloud.google.com/vertex-ai/docs/general/access-control#service-agents).
  required final pulumi.Input<bool> enableCustomServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableCustomServiceAccount': enableCustomServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableCustomServiceAccount: pulumi.decodeInput(
        map['enableCustomServiceAccount'],
        pulumi.decodeBool,
      ),
    );
  }
}
