// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_source_details_response_vmmigration_v1alpha1.dart';
import 'azure_source_details_response_vmmigration_v1alpha1.dart';
import 'encryption_response_vmmigration_v1alpha1.dart';
import 'status_response_vmmigration_v1alpha1.dart';
import 'vmware_source_details_response_vmmigration_v1alpha1.dart';

/// Result data returned by getSource.
class const GetSourceVmmigrationV1alpha1Result({
  /// AWS type source details.
  final AwsSourceDetailsResponseVmmigrationV1alpha1? aws,

  /// Azure type source details.
  final AzureSourceDetailsResponseVmmigrationV1alpha1? azure,

  /// The create time timestamp.
  final String? createTime,

  /// User-provided description of the source.
  final String? description,

  /// Optional. Immutable. The encryption details of the source data stored by the service.
  final EncryptionResponseVmmigrationV1alpha1? encryption,

  /// Provides details on the state of the Source in case of an error.
  final StatusResponseVmmigrationV1alpha1? error,

  /// The labels of the source.
  final Map<String, String>? labels,

  /// The Source name.
  final String? name,

  /// The update time timestamp.
  final String? updateTime,

  /// Vmware type source details.
  final VmwareSourceDetailsResponseVmmigrationV1alpha1? vmware,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aws': ?aws?.toMap(),
      'azure': ?azure?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'encryption': ?encryption?.toMap(),
      'error': ?error?.toMap(),
      'labels': ?labels,
      'name': ?name,
      'updateTime': ?updateTime,
      'vmware': ?vmware?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aws: pulumi.decodeNullableObject(
        map['aws'],
        AwsSourceDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      azure: pulumi.decodeNullableObject(
        map['azure'],
        AzureSourceDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponseVmmigrationV1alpha1.fromMap,
      ),
      error: pulumi.decodeNullableObject(
        map['error'],
        StatusResponseVmmigrationV1alpha1.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vmware: pulumi.decodeNullableObject(
        map['vmware'],
        VmwareSourceDetailsResponseVmmigrationV1alpha1.fromMap,
      ),
    );
  }
}
