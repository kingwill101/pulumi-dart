// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_metadata_response.dart';
import 'status_response.dart';
import 'template_metadata_response.dart';

/// Result data returned by getTemplate.
class const GetTemplateResult({
  /// The template metadata describing the template name, available parameters, etc.
  final TemplateMetadataResponse? metadata,

  /// Describes the runtime metadata with SDKInfo and available parameters.
  final RuntimeMetadataResponse? runtimeMetadata,

  /// The status of the get template request. Any problems with the request will be indicated in the error_details.
  final StatusResponse? status,

  /// Template Type.
  final String? templateType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metadata': ?metadata?.toMap(),
      'runtimeMetadata': ?runtimeMetadata?.toMap(),
      'status': ?status?.toMap(),
      'templateType': ?templateType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        TemplateMetadataResponse.fromMap,
      ),
      runtimeMetadata: pulumi.decodeNullableObject(
        map['runtimeMetadata'],
        RuntimeMetadataResponse.fromMap,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        StatusResponse.fromMap,
      ),
      templateType: pulumi.decodeOptional(
        map['templateType'],
        pulumi.decodeString,
      ),
    );
  }
}
