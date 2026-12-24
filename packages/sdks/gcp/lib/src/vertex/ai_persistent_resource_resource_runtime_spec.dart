// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_persistent_resource_resource_runtime_spec_ray_spec.dart';
import 'ai_persistent_resource_resource_runtime_spec_service_account_spec.dart';

class const AiPersistentResourceResourceRuntimeSpec({
  /// Configuration information for the Ray cluster.
  /// Structure is documented below.
  final pulumi.Input<AiPersistentResourceResourceRuntimeSpecRaySpec?>? raySpec,

  /// Configuration for the use of custom service account to run the workloads.
  /// Structure is documented below.
  final pulumi.Input<
    AiPersistentResourceResourceRuntimeSpecServiceAccountSpec?
  >?
  serviceAccountSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'raySpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourceResourceRuntimeSpecRaySpec,
            Map<String, dynamic>
          >(raySpec, (value) => value.toMap()),
      'serviceAccountSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiPersistentResourceResourceRuntimeSpecServiceAccountSpec,
            Map<String, dynamic>
          >(serviceAccountSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      raySpec: pulumi.decodeOptionalObjectInput(
        map['raySpec'],
        AiPersistentResourceResourceRuntimeSpecRaySpec.fromMap,
      ),
      serviceAccountSpec: pulumi.decodeOptionalObjectInput(
        map['serviceAccountSpec'],
        AiPersistentResourceResourceRuntimeSpecServiceAccountSpec.fromMap,
      ),
    );
  }
}
