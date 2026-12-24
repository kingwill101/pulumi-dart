// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_data.dart';
import 'sbe_partner_info.dart';

/// Scale units will contains list of deployment data
class const ScaleUnits({
  /// Deployment Data to deploy AzureStackHCI Cluster.
  required final pulumi.Input<DeploymentData> deploymentData,

  /// Solution builder extension (SBE) partner properties
  final pulumi.Input<SbePartnerInfo?>? sbePartnerInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentData':
          pulumi.Input.mapInputValue<DeploymentData, Map<String, dynamic>>(
            deploymentData,
            (value) => value.toMap(),
          ),
      'sbePartnerInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SbePartnerInfo,
            Map<String, dynamic>
          >(sbePartnerInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentData: pulumi.decodeObjectInput(
        map['deploymentData'],
        DeploymentData.fromMap,
      ),
      sbePartnerInfo: pulumi.decodeOptionalObjectInput(
        map['sbePartnerInfo'],
        SbePartnerInfo.fromMap,
      ),
    );
  }
}
