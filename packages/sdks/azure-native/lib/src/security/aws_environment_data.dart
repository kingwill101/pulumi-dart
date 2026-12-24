import 'package:pulumi/pulumi.dart' as pulumi;

import 'aws_organizational_data_master.dart';
import 'aws_organizational_data_member.dart';

/// The AWS connector environment data
class const AwsEnvironmentData({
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
  pulumi.Output<AwsEnvironmentDataOrganizationalDataUnion?>?
  get organizationalDataValue => switch (organizationalData) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AwsEnvironmentDataOrganizationalDataUnion?>(
        input,
        (value) => value == null
            ? null
            : AwsEnvironmentDataOrganizationalDataUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentType': environmentType,
      'organizationalData': ?organizationalData,
      'regions': ?regions,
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
sealed class AwsEnvironmentDataOrganizationalDataUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AwsEnvironmentDataOrganizationalDataUnion item => item,
    AwsOrganizationalDataMember item =>
      AwsEnvironmentDataOrganizationalDataUnionAsAwsOrganizationalDataMember(
        item,
      ),
    AwsOrganizationalDataMaster item =>
      AwsEnvironmentDataOrganizationalDataUnionAsAwsOrganizationalDataMaster(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      AwsEnvironmentDataOrganizationalDataUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AwsEnvironmentDataOrganizationalDataUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['organizationMembershipType']) {
    'Member' =>
      AwsEnvironmentDataOrganizationalDataUnionAsAwsOrganizationalDataMember(
        AwsOrganizationalDataMember.fromMap(map),
      ),
    'Organization' =>
      AwsEnvironmentDataOrganizationalDataUnionAsAwsOrganizationalDataMaster(
        AwsOrganizationalDataMaster.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AwsEnvironmentDataOrganizationalDataUnion discriminator',
    ),
  };
}

final class const AwsEnvironmentDataOrganizationalDataUnionAsAwsOrganizationalDataMember(
  final AwsOrganizationalDataMember value,
) extends AwsEnvironmentDataOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Member',
    ...value.toMap(),
  };
}

final class const AwsEnvironmentDataOrganizationalDataUnionAsAwsOrganizationalDataMaster(
  final AwsOrganizationalDataMaster value,
) extends AwsEnvironmentDataOrganizationalDataUnion {
  @override
  Map<String, dynamic> toMap() => {
    'organizationMembershipType': 'Organization',
    ...value.toMap(),
  };
}
