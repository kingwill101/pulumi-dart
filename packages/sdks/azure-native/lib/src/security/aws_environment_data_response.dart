import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_organizational_data_master_response.dart';
import 'aws_organizational_data_member_response.dart';

/// The AWS connector environment data
class const AwsEnvironmentDataResponse({
  /// The AWS account name
  required final pulumi.Input<String> accountName,

  /// The type of the environment data.
  /// Expected value is 'AwsAccount'.
  required final pulumi.Input<String> environmentType,

  /// The AWS account's organizational data
  final pulumi.Input<dynamic>? organizationalData,

  /// list of regions to scan
  final pulumi.Input<List<String>?>? regions,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<double?>? scanInterval,
}) {
  /// Typed view of [organizationalData].
  pulumi.Output<AwsEnvironmentDataResponseOrganizationalDataUnion?>?
  get organizationalDataValue => switch (organizationalData) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<AwsEnvironmentDataResponseOrganizationalDataUnion?>(
            input,
            (value) => value == null
                ? null
                : AwsEnvironmentDataResponseOrganizationalDataUnion.fromValue(
                    value,
                  ),
          ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'environmentType': environmentType,
      'organizationalData': ?organizationalData,
      'regions': ?regions,
      'scanInterval': ?scanInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      organizationalData: pulumi.decodeOptionalInput(
        map['organizationalData'],
        (value) => value,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeNumber,
      ),
    );
  }
}

/// Typed variants selected by the 'organizationMembershipType' wire property.
sealed class AwsEnvironmentDataResponseOrganizationalDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AwsEnvironmentDataResponseOrganizationalDataUnion item => item,
    AwsOrganizationalDataMemberResponse item =>
      AwsEnvironmentDataResponseOrganizationalDataUnionAsAwsOrganizationalDataMemberResponse(
        item,
      ),
    AwsOrganizationalDataMasterResponse item =>
      AwsEnvironmentDataResponseOrganizationalDataUnionAsAwsOrganizationalDataMasterResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AwsEnvironmentDataResponseOrganizationalDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AwsEnvironmentDataResponseOrganizationalDataUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['organizationMembershipType']) {
    'Member' =>
      AwsEnvironmentDataResponseOrganizationalDataUnionAsAwsOrganizationalDataMemberResponse(
        AwsOrganizationalDataMemberResponse.fromMap(map),
      ),
    'Organization' =>
      AwsEnvironmentDataResponseOrganizationalDataUnionAsAwsOrganizationalDataMasterResponse(
        AwsOrganizationalDataMasterResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AwsEnvironmentDataResponseOrganizationalDataUnion discriminator',
    ),
  };
}

final class const AwsEnvironmentDataResponseOrganizationalDataUnionAsAwsOrganizationalDataMemberResponse(
  final AwsOrganizationalDataMemberResponse value,
) extends AwsEnvironmentDataResponseOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Member',
    ...value.toMap(),
  };
}

final class const AwsEnvironmentDataResponseOrganizationalDataUnionAsAwsOrganizationalDataMasterResponse(
  final AwsOrganizationalDataMasterResponse value,
) extends AwsEnvironmentDataResponseOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Organization',
    ...value.toMap(),
  };
}
