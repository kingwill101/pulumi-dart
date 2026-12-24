// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecretsManagerSecret({
  /// The JSON key whose value to extract. The secret must contain JSON when this is set.
  ///
  /// Default - The full secret contents.
  final pulumi.Input<String?>? jsonKey,

  /// The ARN of the Secrets Manager secret whose value is passed to the container.
  required final pulumi.Input<String> secretArn,

  /// The unique ID of the secret version to use.
  ///
  /// Cannot be combined with `versionStage`.
  ///
  /// Default - ECS uses `AWSCURRENT` when neither version selector is set.
  final pulumi.Input<String?>? versionId,

  /// The staging label of the secret version to use, such as `AWSPREVIOUS`.
  ///
  /// Cannot be combined with `versionId`.
  ///
  /// Default - ECS uses `AWSCURRENT` when neither version selector is set.
  final pulumi.Input<String?>? versionStage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsonKey': ?jsonKey,
      'secretArn': secretArn,
      'versionId': ?versionId,
      'versionStage': ?versionStage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsonKey: pulumi.decodeOptionalInput(map['jsonKey'], pulumi.decodeString),
      secretArn: pulumi.decodeInput(map['secretArn'], pulumi.decodeString),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      versionStage: pulumi.decodeOptionalInput(
        map['versionStage'],
        pulumi.decodeString,
      ),
    );
  }
}
