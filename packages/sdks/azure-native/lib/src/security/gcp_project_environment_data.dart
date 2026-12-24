import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcp_organizational_data_member.dart';
import 'gcp_organizational_data_organization.dart';
import 'gcp_project_details.dart';

/// The GCP project connector environment data
class const GcpProjectEnvironmentData({
  /// The type of the environment data.
  /// Expected value is 'GcpProject'.
  required final pulumi.Input<String> environmentType,

  /// The Gcp project's organizational data
  final pulumi.Input<dynamic>? organizationalData,

  /// The Gcp project's details
  final pulumi.Input<GcpProjectDetails?>? projectDetails,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<double?>? scanInterval,
}) {
  /// Typed view of [organizationalData].
  pulumi.Output<GcpProjectEnvironmentDataOrganizationalDataUnion?>?
  get organizationalDataValue => switch (organizationalData) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<GcpProjectEnvironmentDataOrganizationalDataUnion?>(
            input,
            (value) => value == null
                ? null
                : GcpProjectEnvironmentDataOrganizationalDataUnion.fromValue(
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
            GcpProjectDetails,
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
        GcpProjectDetails.fromMap,
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeNumber,
      ),
    );
  }
}

/// Typed variants selected by the 'organizationMembershipType' wire property.
sealed class GcpProjectEnvironmentDataOrganizationalDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GcpProjectEnvironmentDataOrganizationalDataUnion item => item,
    GcpOrganizationalDataMember item =>
      GcpProjectEnvironmentDataOrganizationalDataUnionAsGcpOrganizationalDataMember(
        item,
      ),
    GcpOrganizationalDataOrganization item =>
      GcpProjectEnvironmentDataOrganizationalDataUnionAsGcpOrganizationalDataOrganization(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GcpProjectEnvironmentDataOrganizationalDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GcpProjectEnvironmentDataOrganizationalDataUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['organizationMembershipType']) {
    'Member' =>
      GcpProjectEnvironmentDataOrganizationalDataUnionAsGcpOrganizationalDataMember(
        GcpOrganizationalDataMember.fromMap(map),
      ),
    'Organization' =>
      GcpProjectEnvironmentDataOrganizationalDataUnionAsGcpOrganizationalDataOrganization(
        GcpOrganizationalDataOrganization.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GcpProjectEnvironmentDataOrganizationalDataUnion discriminator',
    ),
  };
}

final class const GcpProjectEnvironmentDataOrganizationalDataUnionAsGcpOrganizationalDataMember(
  final GcpOrganizationalDataMember value,
) extends GcpProjectEnvironmentDataOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Member',
    ...value.toMap(),
  };
}

final class const GcpProjectEnvironmentDataOrganizationalDataUnionAsGcpOrganizationalDataOrganization(
  final GcpOrganizationalDataOrganization value,
) extends GcpProjectEnvironmentDataOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Organization',
    ...value.toMap(),
  };
}
