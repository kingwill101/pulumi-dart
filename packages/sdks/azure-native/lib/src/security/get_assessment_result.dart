// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_links_response.dart';
import 'assessment_status_response_response.dart';
import 'security_assessment_metadata_properties_response.dart';
import 'security_assessment_partner_data_response.dart';

/// Result data returned by getAssessment.
class const GetAssessmentResult({
  /// Additional data regarding the assessment
  final Map<String, String>? additionalData,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// User friendly display name of the assessment
  final String? displayName,

  /// Resource Id
  final String? id,

  /// Links relevant to the assessment
  final AssessmentLinksResponse? links,

  /// Describes properties of an assessment metadata.
  final SecurityAssessmentMetadataPropertiesResponse? metadata,

  /// Resource name
  final String? name,

  /// Data regarding 3rd party partner integration
  final SecurityAssessmentPartnerDataResponse? partnersData,

  /// Details of the resource that was assessed
  final dynamic resourceDetails,

  /// The result of the assessment
  final AssessmentStatusResponseResponse? status,

  /// Resource type
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData,
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'id': ?id,
      'links': ?links?.toMap(),
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'partnersData': ?partnersData?.toMap(),
      'resourceDetails': ?resourceDetails,
      'status': ?status?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptional(
        map['additionalData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      links: pulumi.decodeNullableObject(
        map['links'],
        AssessmentLinksResponse.fromMap,
      ),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        SecurityAssessmentMetadataPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partnersData: pulumi.decodeNullableObject(
        map['partnersData'],
        SecurityAssessmentPartnerDataResponse.fromMap,
      ),
      resourceDetails: pulumi.decodeOptional(
        map['resourceDetails'],
        (value) => value,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        AssessmentStatusResponseResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
