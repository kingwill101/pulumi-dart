// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OperationContextOptions({
  /// Whether the stack should be deleted after it is destroyed.
  final pulumi.Input<bool?>? deleteAfterDestroy,

  /// The shell to use to run commands during the deployment. Defaults to 'bash'.
  final pulumi.Input<String?>? shell,

  /// Skip the default dependency installation step - use this to customize the dependency installation (e.g. if using yarn or poetry)
  final pulumi.Input<bool?>? skipInstallDependencies,

  /// Skip intermediate deployments (Consolidate multiple deployments of the same type into one deployment)
  final pulumi.Input<bool?>? skipIntermediateDeployments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteAfterDestroy': ?deleteAfterDestroy,
      'shell': ?shell,
      'skipInstallDependencies': ?skipInstallDependencies,
      'skipIntermediateDeployments': ?skipIntermediateDeployments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteAfterDestroy: pulumi.decodeOptionalInput(
        map['deleteAfterDestroy'],
        pulumi.decodeBool,
      ),
      shell: pulumi.decodeOptionalInput(map['shell'], pulumi.decodeString),
      skipInstallDependencies: pulumi.decodeOptionalInput(
        map['skipInstallDependencies'],
        pulumi.decodeBool,
      ),
      skipIntermediateDeployments: pulumi.decodeOptionalInput(
        map['skipIntermediateDeployments'],
        pulumi.decodeBool,
      ),
    );
  }
}
