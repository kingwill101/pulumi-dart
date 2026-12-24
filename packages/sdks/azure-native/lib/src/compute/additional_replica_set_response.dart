// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the additional replica set information.
class const AdditionalReplicaSetResponse({
  /// The number of direct drive replicas of the Image Version to be created.This Property is updatable
  final pulumi.Input<int?>? regionalReplicaCount,

  /// Specifies the storage account type to be used to create the direct drive replicas
  final pulumi.Input<String?>? storageAccountType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'regionalReplicaCount': ?regionalReplicaCount,
      'storageAccountType': ?storageAccountType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      regionalReplicaCount: pulumi.decodeOptionalInput(
        map['regionalReplicaCount'],
        pulumi.decodeInt,
      ),
      storageAccountType: pulumi.decodeOptionalInput(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
    );
  }
}
