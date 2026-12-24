// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SourceControlSlotGithubActionConfigurationCodeConfiguration({
  /// The value to use for the Runtime Stack in the workflow file content for code base apps. Changing this forces a new resource to be created. Possible values are `dotnetcore`, `spring`, `tomcat`, `node` and `python`.
  required final pulumi.Input<String> runtimeStack,

  /// The value to use for the Runtime Version in the workflow file content for code base apps. Changing this forces a new resource to be created.
  required final pulumi.Input<String> runtimeVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'runtimeStack': runtimeStack,
      'runtimeVersion': runtimeVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      runtimeStack: pulumi.decodeInput(
        map['runtimeStack'],
        pulumi.decodeString,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
