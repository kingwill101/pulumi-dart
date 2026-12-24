import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_integration_runtime_key_authorization.dart';
import 'linked_integration_runtime_rbac_authorization.dart';

/// Self-hosted integration runtime.
class const SelfHostedIntegrationRuntime({
  /// Integration runtime description.
  final pulumi.Input<String?>? description,

  /// The base definition of a linked integration runtime.
  final pulumi.Input<dynamic>? linkedInfo,

  /// An alternative option to ensure interactive authoring function when your self-hosted integration runtime is unable to establish a connection with Azure Relay.
  final pulumi.Input<bool?>? selfContainedInteractiveAuthoringEnabled,

  /// The type of integration runtime.
  /// Expected value is 'SelfHosted'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [linkedInfo].
  pulumi.Output<SelfHostedIntegrationRuntimeLinkedInfoUnion?>?
  get linkedInfoValue => switch (linkedInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<SelfHostedIntegrationRuntimeLinkedInfoUnion?>(
        input,
        (value) => value == null
            ? null
            : SelfHostedIntegrationRuntimeLinkedInfoUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'linkedInfo': ?linkedInfo,
      'selfContainedInteractiveAuthoringEnabled':
          ?selfContainedInteractiveAuthoringEnabled,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      linkedInfo: pulumi.decodeOptionalInput(
        map['linkedInfo'],
        (value) => value,
      ),
      selfContainedInteractiveAuthoringEnabled: pulumi.decodeOptionalInput(
        map['selfContainedInteractiveAuthoringEnabled'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'authorizationType' wire property.
sealed class SelfHostedIntegrationRuntimeLinkedInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SelfHostedIntegrationRuntimeLinkedInfoUnion item => item,
    LinkedIntegrationRuntimeKeyAuthorization item =>
      SelfHostedIntegrationRuntimeLinkedInfoUnionAsLinkedIntegrationRuntimeKeyAuthorization(
        item,
      ),
    LinkedIntegrationRuntimeRbacAuthorization item =>
      SelfHostedIntegrationRuntimeLinkedInfoUnionAsLinkedIntegrationRuntimeRbacAuthorization(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SelfHostedIntegrationRuntimeLinkedInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SelfHostedIntegrationRuntimeLinkedInfoUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['authorizationType']) {
    'Key' =>
      SelfHostedIntegrationRuntimeLinkedInfoUnionAsLinkedIntegrationRuntimeKeyAuthorization(
        LinkedIntegrationRuntimeKeyAuthorization.fromMap(map),
      ),
    'RBAC' =>
      SelfHostedIntegrationRuntimeLinkedInfoUnionAsLinkedIntegrationRuntimeRbacAuthorization(
        LinkedIntegrationRuntimeRbacAuthorization.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SelfHostedIntegrationRuntimeLinkedInfoUnion discriminator',
    ),
  };
}

final class const SelfHostedIntegrationRuntimeLinkedInfoUnionAsLinkedIntegrationRuntimeKeyAuthorization(
  final LinkedIntegrationRuntimeKeyAuthorization value,
) extends SelfHostedIntegrationRuntimeLinkedInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authorizationType': 'Key',
    ...value.toMap(),
  };
}

final class const SelfHostedIntegrationRuntimeLinkedInfoUnionAsLinkedIntegrationRuntimeRbacAuthorization(
  final LinkedIntegrationRuntimeRbacAuthorization value,
) extends SelfHostedIntegrationRuntimeLinkedInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authorizationType': 'RBAC',
    ...value.toMap(),
  };
}
