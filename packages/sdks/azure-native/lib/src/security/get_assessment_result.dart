import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_links_response.dart';
import 'assessment_status_response_response.dart';
import 'azure_resource_details_response.dart';
import 'on_premise_resource_details_response.dart';
import 'on_premise_sql_resource_details_response.dart';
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
  /// Typed view of [resourceDetails].
  GetAssessmentResultResourceDetailsUnion? get resourceDetailsValue =>
      pulumi.decodeOptional(
        resourceDetails,
        GetAssessmentResultResourceDetailsUnion.fromValue,
      );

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

/// Typed variants selected by the 'source' wire property.
sealed class GetAssessmentResultResourceDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetAssessmentResultResourceDetailsUnion item => item,
    AzureResourceDetailsResponse item =>
      GetAssessmentResultResourceDetailsUnionAsAzureResourceDetailsResponse(
        item,
      ),
    OnPremiseResourceDetailsResponse item =>
      GetAssessmentResultResourceDetailsUnionAsOnPremiseResourceDetailsResponse(
        item,
      ),
    OnPremiseSqlResourceDetailsResponse item =>
      GetAssessmentResultResourceDetailsUnionAsOnPremiseSqlResourceDetailsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetAssessmentResultResourceDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetAssessmentResultResourceDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['source']) {
    'Azure' =>
      GetAssessmentResultResourceDetailsUnionAsAzureResourceDetailsResponse(
        AzureResourceDetailsResponse.fromMap(map),
      ),
    'OnPremise' =>
      GetAssessmentResultResourceDetailsUnionAsOnPremiseResourceDetailsResponse(
        OnPremiseResourceDetailsResponse.fromMap(map),
      ),
    'OnPremiseSql' =>
      GetAssessmentResultResourceDetailsUnionAsOnPremiseSqlResourceDetailsResponse(
        OnPremiseSqlResourceDetailsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetAssessmentResultResourceDetailsUnion discriminator',
    ),
  };
}

final class const GetAssessmentResultResourceDetailsUnionAsAzureResourceDetailsResponse(
  final AzureResourceDetailsResponse value,
) extends GetAssessmentResultResourceDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'source': 'Azure', ...value.toMap()};
}

final class const GetAssessmentResultResourceDetailsUnionAsOnPremiseResourceDetailsResponse(
  final OnPremiseResourceDetailsResponse value,
) extends GetAssessmentResultResourceDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'source': 'OnPremise', ...value.toMap()};
}

final class const GetAssessmentResultResourceDetailsUnionAsOnPremiseSqlResourceDetailsResponse(
  final OnPremiseSqlResourceDetailsResponse value,
) extends GetAssessmentResultResourceDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'source': 'OnPremiseSql', ...value.toMap()};
}
