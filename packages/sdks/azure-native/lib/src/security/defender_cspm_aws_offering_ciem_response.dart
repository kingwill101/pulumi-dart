// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'defender_cspm_aws_offering_ciem_ciem_discovery_response.dart';
import 'defender_cspm_aws_offering_ciem_ciem_oidc_response.dart';

/// Defenders CSPM Permissions Management offering configurations
class const DefenderCspmAwsOfferingCiemResponse({
  /// Defender CSPM Permissions Management discovery configuration
  final pulumi.Input<DefenderCspmAwsOfferingCiemCiemDiscoveryResponse?>?
  ciemDiscovery,

  /// AWS Defender CSPM Permissions Management OIDC (open id connect) connection configurations
  final pulumi.Input<DefenderCspmAwsOfferingCiemCiemOidcResponse?>? ciemOidc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ciemDiscovery':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingCiemCiemDiscoveryResponse,
            Map<String, dynamic>
          >(ciemDiscovery, (value) => value.toMap()),
      'ciemOidc':
          ?pulumi.Input.mapOptionalInputValue<
            DefenderCspmAwsOfferingCiemCiemOidcResponse,
            Map<String, dynamic>
          >(ciemOidc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ciemDiscovery: pulumi.decodeOptionalObjectInput(
        map['ciemDiscovery'],
        DefenderCspmAwsOfferingCiemCiemDiscoveryResponse.fromMap,
      ),
      ciemOidc: pulumi.decodeOptionalObjectInput(
        map['ciemOidc'],
        DefenderCspmAwsOfferingCiemCiemOidcResponse.fromMap,
      ),
    );
  }
}
