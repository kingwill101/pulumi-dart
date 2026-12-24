// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskDockerStep({
  /// Specifies a map of arguments to be used when executing this step.
  final pulumi.Input<Map<String, String>?>? arguments,

  /// Should the image cache be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? cacheEnabled,

  /// The token (Git PAT or SAS token of storage account blob) associated with the context for this step.
  required final pulumi.Input<String> contextAccessToken,

  /// The URL (absolute or relative) of the source context for this step. If the context is an url you can reference a specific branch or folder via `#branch:folder`.
  required final pulumi.Input<String> contextPath,

  /// The Dockerfile path relative to the source context.
  required final pulumi.Input<String> dockerfilePath,

  /// Specifies a list of fully qualified image names including the repository and tag.
  final pulumi.Input<List<String>?>? imageNames,

  /// Should the image built be pushed to the registry or not? Defaults to `true`.
  final pulumi.Input<bool?>? pushEnabled,

  /// Specifies a map of *secret* arguments to be used when executing this step.
  final pulumi.Input<Map<String, String>?>? secretArguments,

  /// The name of the target build stage for the docker build.
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'cacheEnabled': ?cacheEnabled,
      'contextAccessToken': contextAccessToken,
      'contextPath': contextPath,
      'dockerfilePath': dockerfilePath,
      'imageNames': ?imageNames,
      'pushEnabled': ?pushEnabled,
      'secretArguments': ?secretArguments,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cacheEnabled: pulumi.decodeOptionalInput(
        map['cacheEnabled'],
        pulumi.decodeBool,
      ),
      contextAccessToken: pulumi.decodeInput(
        map['contextAccessToken'],
        pulumi.decodeString,
      ),
      contextPath: pulumi.decodeInput(map['contextPath'], pulumi.decodeString),
      dockerfilePath: pulumi.decodeInput(
        map['dockerfilePath'],
        pulumi.decodeString,
      ),
      imageNames: pulumi.decodeOptionalInput(
        map['imageNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pushEnabled: pulumi.decodeOptionalInput(
        map['pushEnabled'],
        pulumi.decodeBool,
      ),
      secretArguments: pulumi.decodeOptionalInput(
        map['secretArguments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
