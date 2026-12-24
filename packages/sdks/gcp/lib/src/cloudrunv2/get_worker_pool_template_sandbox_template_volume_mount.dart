// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerPoolTemplateSandboxTemplateVolumeMount({
  /// Path within the container at which the volume should be mounted. Must not contain ':'. For Cloud SQL volumes, it can be left empty, or must otherwise be /cloudsql. All instances defined in the Volume will be available as /cloudsql/[instance]. For more information on Cloud SQL volumes, visit https://cloud.google.com/sql/docs/mysql/connect-run
  required final pulumi.Input<String> mountPath,

  /// The name of the Cloud Run v2 Worker Pool.
  required final pulumi.Input<String> name,

  /// Path within the volume from which the container's volume should be mounted.
  required final pulumi.Input<String> subPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountPath': mountPath,
      'name': name,
      'subPath': subPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subPath: pulumi.decodeInput(map['subPath'], pulumi.decodeString),
    );
  }
}
