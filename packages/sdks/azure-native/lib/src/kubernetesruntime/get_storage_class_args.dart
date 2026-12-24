// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesruntime_get_storage_class_args_doc}
/// Arguments for getStorageClass.
/// {@endtemplate}
/// {@macro pulumi_kubernetesruntime_get_storage_class_args_doc}
class const GetStorageClassArgs({
  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> resourceUri,

  /// The name of the the storage class
  required final pulumi.Input<String> storageClassName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceUri': resourceUri,
      'storageClassName': storageClassName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceUri: pulumi.decodeInput(map['resourceUri'], pulumi.decodeString),
      storageClassName: pulumi.decodeInput(
        map['storageClassName'],
        pulumi.decodeString,
      ),
    );
  }
}
