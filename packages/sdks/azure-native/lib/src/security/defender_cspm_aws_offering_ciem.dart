// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_aws_offering_ciem_ciem_discovery.dart';
import 'defender_cspm_aws_offering_ciem_ciem_oidc.dart';

/// Defenders CSPM Permissions Management offering configurations
class const DefenderCspmAwsOfferingCiem({
  /// Defender CSPM Permissions Management discovery configuration
  final pulumi.Input<DefenderCspmAwsOfferingCiemCiemDiscovery?>? ciemDiscovery,

  /// AWS Defender CSPM Permissions Management OIDC (open id connect) connection configurations
  final pulumi.Input<DefenderCspmAwsOfferingCiemCiemOidc?>? ciemOidc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciemDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingCiemCiemDiscovery,
            Map<String, dynamic>
          >(ciemDiscovery, (value) => value.toMap()),
      'ciemOidc':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingCiemCiemOidc,
            Map<String, dynamic>
          >(ciemOidc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciemDiscovery: pulumi.decodeOptionalObjectInput(
        map['ciemDiscovery'],
        DefenderCspmAwsOfferingCiemCiemDiscovery.fromMap,
      ),
      ciemOidc: pulumi.decodeOptionalObjectInput(
        map['ciemOidc'],
        DefenderCspmAwsOfferingCiemCiemOidc.fromMap,
      ),
    );
  }
}
