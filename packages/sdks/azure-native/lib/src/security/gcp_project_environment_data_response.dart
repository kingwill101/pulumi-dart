import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcp_organizational_data_member_response.dart';
import 'gcp_organizational_data_organization_response.dart';
import 'gcp_project_details_response.dart';

/// The GCP project connector environment data
class const GcpProjectEnvironmentDataResponse({
  /// The type of the environment data.
  /// Expected value is 'GcpProject'.
  required final pulumi.Input<String> environmentType,

  /// The Gcp project's organizational data
  final pulumi.Input<dynamic>? organizationalData,

  /// The Gcp project's details
  final pulumi.Input<GcpProjectDetailsResponse?>? projectDetails,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<double?>? scanInterval,
}) {
  /// Typed view of [organizationalData].
  pulumi.Output<GcpProjectEnvironmentDataResponseOrganizationalDataUnion?>?
  get organizationalDataValue => switch (organizationalData) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        GcpProjectEnvironmentDataResponseOrganizationalDataUnion?
      >(
        input,
        (value) => value == null
            ? null
            : GcpProjectEnvironmentDataResponseOrganizationalDataUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentType': environmentType,
      'organizationalData': ?organizationalData,
      'projectDetails':
          ?pulumi.Input.mapOptionalInputValue<
            GcpProjectDetailsResponse,
            Map<String, dynamic>
          >(projectDetails, (value) => value.toMap()),
      'scanInterval': ?scanInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      organizationalData: pulumi.decodeOptionalInput(
        map['organizationalData'],
        (value) => value,
      ),
      projectDetails: pulumi.decodeOptionalObjectInput(
        map['projectDetails'],
        GcpProjectDetailsResponse.fromMap,
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeNumber,
      ),
    );
  }
}

/// Typed variants selected by the 'organizationMembershipType' wire property.
sealed class GcpProjectEnvironmentDataResponseOrganizationalDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GcpProjectEnvironmentDataResponseOrganizationalDataUnion item => item,
    GcpOrganizationalDataMemberResponse item =>
      GcpProjectEnvironmentDataResponseOrganizationalDataUnionAsGcpOrganizationalDataMemberResponse(
        item,
      ),
    GcpOrganizationalDataOrganizationResponse item =>
      GcpProjectEnvironmentDataResponseOrganizationalDataUnionAsGcpOrganizationalDataOrganizationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GcpProjectEnvironmentDataResponseOrganizationalDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GcpProjectEnvironmentDataResponseOrganizationalDataUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['organizationMembershipType']) {
    'Member' =>
      GcpProjectEnvironmentDataResponseOrganizationalDataUnionAsGcpOrganizationalDataMemberResponse(
        GcpOrganizationalDataMemberResponse.fromMap(map),
      ),
    'Organization' =>
      GcpProjectEnvironmentDataResponseOrganizationalDataUnionAsGcpOrganizationalDataOrganizationResponse(
        GcpOrganizationalDataOrganizationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GcpProjectEnvironmentDataResponseOrganizationalDataUnion discriminator',
    ),
  };
}

final class const GcpProjectEnvironmentDataResponseOrganizationalDataUnionAsGcpOrganizationalDataMemberResponse(
  final GcpOrganizationalDataMemberResponse value,
) extends GcpProjectEnvironmentDataResponseOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Member',
    ...value.toMap(),
  };
}

final class const GcpProjectEnvironmentDataResponseOrganizationalDataUnionAsGcpOrganizationalDataOrganizationResponse(
  final GcpOrganizationalDataOrganizationResponse value,
) extends GcpProjectEnvironmentDataResponseOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Organization',
    ...value.toMap(),
  };
}
