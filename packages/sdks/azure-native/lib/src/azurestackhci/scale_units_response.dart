// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_data_response.dart';
import 'sbe_partner_info_response.dart';

/// Scale units will contains list of deployment data
class const ScaleUnitsResponse({
  /// Deployment Data to deploy AzureStackHCI Cluster.
  required final pulumi.Input<DeploymentDataResponse> deploymentData,

  /// Solution builder extension (SBE) partner properties
  final pulumi.Input<SbePartnerInfoResponse?>? sbePartnerInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentData':
          pulumi.Input.mapInputValue<
            DeploymentDataResponse,
            Map<String, dynamic>
          >(deploymentData, (value) => value.toMap()),
      'sbePartnerInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SbePartnerInfoResponse,
            Map<String, dynamic>
          >(sbePartnerInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentData: pulumi.decodeObjectInput(
        map['deploymentData'],
        DeploymentDataResponse.fromMap,
      ),
      sbePartnerInfo: pulumi.decodeOptionalObjectInput(
        map['sbePartnerInfo'],
        SbePartnerInfoResponse.fromMap,
      ),
    );
  }
}
