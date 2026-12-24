// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_workload_target_resource_gcp_resource.dart';

class const RestoreWorkloadTargetResource({
  /// Output only. Details of the native Google Cloud resource created as part of restore.
  /// Structure is documented below.
  final pulumi.Input<RestoreWorkloadTargetResourceGcpResource?>? gcpResource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcpResource':
          ?pulumi.Input.mapOptionalInputValue<
            RestoreWorkloadTargetResourceGcpResource,
            Map<String, dynamic>
          >(gcpResource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpResource: pulumi.decodeOptionalObjectInput(
        map['gcpResource'],
        RestoreWorkloadTargetResourceGcpResource.fromMap,
      ),
    );
  }
}
