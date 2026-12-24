import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_integration_runtime_key_authorization_response.dart';
import 'linked_integration_runtime_rbac_authorization_response.dart';

/// Self-hosted integration runtime.
class const SelfHostedIntegrationRuntimeResponse({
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
  pulumi.Output<SelfHostedIntegrationRuntimeResponseLinkedInfoUnion?>?
  get linkedInfoValue => switch (linkedInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        SelfHostedIntegrationRuntimeResponseLinkedInfoUnion?
      >(
        input,
        (value) => value == null
            ? null
            : SelfHostedIntegrationRuntimeResponseLinkedInfoUnion.fromValue(
                value,
              ),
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
sealed class SelfHostedIntegrationRuntimeResponseLinkedInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SelfHostedIntegrationRuntimeResponseLinkedInfoUnion item => item,
    LinkedIntegrationRuntimeKeyAuthorizationResponse item =>
      SelfHostedIntegrationRuntimeResponseLinkedInfoUnionAsLinkedIntegrationRuntimeKeyAuthorizationResponse(
        item,
      ),
    LinkedIntegrationRuntimeRbacAuthorizationResponse item =>
      SelfHostedIntegrationRuntimeResponseLinkedInfoUnionAsLinkedIntegrationRuntimeRbacAuthorizationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SelfHostedIntegrationRuntimeResponseLinkedInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SelfHostedIntegrationRuntimeResponseLinkedInfoUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['authorizationType']) {
    'Key' =>
      SelfHostedIntegrationRuntimeResponseLinkedInfoUnionAsLinkedIntegrationRuntimeKeyAuthorizationResponse(
        LinkedIntegrationRuntimeKeyAuthorizationResponse.fromMap(map),
      ),
    'RBAC' =>
      SelfHostedIntegrationRuntimeResponseLinkedInfoUnionAsLinkedIntegrationRuntimeRbacAuthorizationResponse(
        LinkedIntegrationRuntimeRbacAuthorizationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SelfHostedIntegrationRuntimeResponseLinkedInfoUnion discriminator',
    ),
  };
}

final class const SelfHostedIntegrationRuntimeResponseLinkedInfoUnionAsLinkedIntegrationRuntimeKeyAuthorizationResponse(
  final LinkedIntegrationRuntimeKeyAuthorizationResponse value,
) extends SelfHostedIntegrationRuntimeResponseLinkedInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authorizationType': 'Key',
    ...value.toMap(),
  };
}

final class const SelfHostedIntegrationRuntimeResponseLinkedInfoUnionAsLinkedIntegrationRuntimeRbacAuthorizationResponse(
  final LinkedIntegrationRuntimeRbacAuthorizationResponse value,
) extends SelfHostedIntegrationRuntimeResponseLinkedInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'authorizationType': 'RBAC',
    ...value.toMap(),
  };
}
