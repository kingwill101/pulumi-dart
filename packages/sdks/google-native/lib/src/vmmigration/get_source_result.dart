// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_source_details_response.dart';
import 'azure_source_details_response.dart';
import 'encryption_response.dart';
import 'vmware_source_details_response.dart';

/// Result data returned by getSource.
class const GetSourceResult({
  /// AWS type source details.
  final AwsSourceDetailsResponse? aws,

  /// Azure type source details.
  final AzureSourceDetailsResponse? azure,

  /// The create time timestamp.
  final String? createTime,

  /// User-provided description of the source.
  final String? description,

  /// Optional. Immutable. The encryption details of the source data stored by the service.
  final EncryptionResponse? encryption,

  /// The labels of the source.
  final Map<String, String>? labels,

  /// The Source name.
  final String? name,

  /// The update time timestamp.
  final String? updateTime,

  /// Vmware type source details.
  final VmwareSourceDetailsResponse? vmware,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aws': ?aws?.toMap(),
      'azure': ?azure?.toMap(),
      'createTime': ?createTime,
      'description': ?description,
      'encryption': ?encryption?.toMap(),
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
        AwsSourceDetailsResponse.fromMap,
      ),
      azure: pulumi.decodeNullableObject(
        map['azure'],
        AzureSourceDetailsResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      vmware: pulumi.decodeNullableObject(
        map['vmware'],
        VmwareSourceDetailsResponse.fromMap,
      ),
    );
  }
}
