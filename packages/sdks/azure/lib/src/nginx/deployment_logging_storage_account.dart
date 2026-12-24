// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeploymentLoggingStorageAccount({
  final pulumi.Input<String?>? containerName,

  /// The name which should be used for this NGINX Deployment. Changing this forces a new NGINX Deployment to be created.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'containerName': ?containerName, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
