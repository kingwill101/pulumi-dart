// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
