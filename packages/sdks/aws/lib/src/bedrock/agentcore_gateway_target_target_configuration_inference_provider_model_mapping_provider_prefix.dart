// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreGatewayTargetTargetConfigurationInferenceProviderModelMappingProviderPrefix({
  /// Single character that separates the provider prefix from the model name (for example, `.`). Defaults to `.`.
  final pulumi.Input<String?>? separator,

  /// Whether to allow clients to omit the provider prefix from model IDs. If `true`, the gateway accepts model IDs without the prefix and restores the full prefixed form before forwarding to the provider. Defaults to `false`.
  final pulumi.Input<bool?>? strip,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'separator': ?separator, 'strip': ?strip};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      separator: pulumi.decodeOptionalInput(
        map['separator'],
        pulumi.decodeString,
      ),
      strip: pulumi.decodeOptionalInput(map['strip'], pulumi.decodeBool),
    );
  }
}
