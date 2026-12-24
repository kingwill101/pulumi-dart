import 'package:pulumi/pulumi.dart' as pulumi;

import 'assessment_status.dart';
import 'azure_resource_details.dart';
import 'on_premise_resource_details.dart';
import 'on_premise_sql_resource_details.dart';
import 'security_assessment_metadata_properties.dart';
import 'security_assessment_partner_data.dart';

/// {@template pulumi_security_assessment_args_doc}
/// The set of arguments for Assessment.
/// {@endtemplate}
/// {@macro pulumi_security_assessment_args_doc}
class const AssessmentArgs({
  /// Additional data regarding the assessment
  final pulumi.Input<Map<String, String>?>? additionalData,

  /// The Assessment Key - Unique key for the assessment type
  final pulumi.Input<String?>? assessmentName,

  /// Describes properties of an assessment metadata.
  final pulumi.Input<SecurityAssessmentMetadataProperties?>? metadata,

  /// Data regarding 3rd party partner integration
  final pulumi.Input<SecurityAssessmentPartnerData?>? partnersData,

  /// Details of the resource that was assessed
  required final pulumi.Input<dynamic> resourceDetails,

  /// The identifier of the resource.
  required final pulumi.Input<String> resourceId,

  /// The result of the assessment
  required final pulumi.Input<AssessmentStatus> status,
}) {
  /// Typed view of [resourceDetails].
  pulumi.Output<AssessmentArgsResourceDetailsUnion> get resourceDetailsValue =>
      pulumi.decodeUnionInput<AssessmentArgsResourceDetailsUnion>(
        resourceDetails,
        AssessmentArgsResourceDetailsUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalData': ?additionalData,
      'assessmentName': ?assessmentName,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityAssessmentMetadataProperties,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'partnersData':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityAssessmentPartnerData,
            Map<String, dynamic>
          >(partnersData, (value) => value.toMap()),
      'resourceDetails': resourceDetails,
      'resourceId': resourceId,
      'status':
          pulumi.Input.mapInputValue<AssessmentStatus, Map<String, dynamic>>(
            status,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalData: pulumi.decodeOptionalInput(
        map['additionalData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      assessmentName: pulumi.decodeOptionalInput(
        map['assessmentName'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        SecurityAssessmentMetadataProperties.fromMap,
      ),
      partnersData: pulumi.decodeOptionalObjectInput(
        map['partnersData'],
        SecurityAssessmentPartnerData.fromMap,
      ),
      resourceDetails: pulumi.decodeInput(
        map['resourceDetails'],
        (value) => value,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      status: pulumi.decodeObjectInput(map['status'], AssessmentStatus.fromMap),
    );
  }
}

/// Typed variants selected by the 'source' wire property.
sealed class AssessmentArgsResourceDetailsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AssessmentArgsResourceDetailsUnion item => item,
    AzureResourceDetails item =>
      AssessmentArgsResourceDetailsUnionAsAzureResourceDetails(item),
    OnPremiseResourceDetails item =>
      AssessmentArgsResourceDetailsUnionAsOnPremiseResourceDetails(item),
    OnPremiseSqlResourceDetails item =>
      AssessmentArgsResourceDetailsUnionAsOnPremiseSqlResourceDetails(item),
    Map map => pulumi.decodeObject(
      map,
      AssessmentArgsResourceDetailsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AssessmentArgsResourceDetailsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['source']) {
    'Azure' => AssessmentArgsResourceDetailsUnionAsAzureResourceDetails(
      AzureResourceDetails.fromMap(map),
    ),
    'OnPremise' => AssessmentArgsResourceDetailsUnionAsOnPremiseResourceDetails(
      OnPremiseResourceDetails.fromMap(map),
    ),
    'OnPremiseSql' =>
      AssessmentArgsResourceDetailsUnionAsOnPremiseSqlResourceDetails(
        OnPremiseSqlResourceDetails.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AssessmentArgsResourceDetailsUnion discriminator',
    ),
  };
}

final class const AssessmentArgsResourceDetailsUnionAsAzureResourceDetails(
  final AzureResourceDetails value,
) extends AssessmentArgsResourceDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'source': 'Azure', ...value.toMap()};
}

final class const AssessmentArgsResourceDetailsUnionAsOnPremiseResourceDetails(
  final OnPremiseResourceDetails value,
) extends AssessmentArgsResourceDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'source': 'OnPremise', ...value.toMap()};
}

final class const AssessmentArgsResourceDetailsUnionAsOnPremiseSqlResourceDetails(
  final OnPremiseSqlResourceDetails value,
) extends AssessmentArgsResourceDetailsUnion {
  @override
  Map<String, dynamic> toMap() => {'source': 'OnPremiseSql', ...value.toMap()};
}
