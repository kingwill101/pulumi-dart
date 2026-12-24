// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_get_containers_get_containers_args_doc}
/// Arguments for getContainers.
/// {@endtemplate}
/// {@macro pulumi_storage_get_containers_get_containers_args_doc}
class const GetContainersArgs({
  /// A prefix match used for the Storage Container `name` field.
  final pulumi.Input<String?>? namePrefix,

  /// The ID of the Storage Account that the Storage Containers reside in.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'namePrefix': ?namePrefix,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
