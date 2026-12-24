// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appplatform_spring_cloud_storage_spring_cloud_storage_args_doc}
/// The set of arguments for SpringCloudStorage.
/// {@endtemplate}
/// {@macro pulumi_appplatform_spring_cloud_storage_spring_cloud_storage_args_doc}
class const SpringCloudStorageArgs({
  /// The name which should be used for this Spring Cloud Storage. Changing this forces a new Spring Cloud Storage to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Spring Cloud Service where the Spring Cloud Storage should exist. Changing this forces a new Spring Cloud Storage to be created.
  required final pulumi.Input<String> springCloudServiceId,

  /// The access key of the Azure Storage Account.
  required final pulumi.Input<String> storageAccountKey,

  /// The account name of the Azure Storage Account.
  required final pulumi.Input<String> storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'springCloudServiceId': springCloudServiceId,
      'storageAccountKey': storageAccountKey,
      'storageAccountName': storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      springCloudServiceId: pulumi.decodeInput(
        map['springCloudServiceId'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
