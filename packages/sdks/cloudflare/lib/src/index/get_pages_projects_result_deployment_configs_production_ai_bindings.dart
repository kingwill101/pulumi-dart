import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPagesProjectsResultDeploymentConfigsProductionAiBindings({
  required final pulumi.Input<String> projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectId': projectId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
    );
  }
}
