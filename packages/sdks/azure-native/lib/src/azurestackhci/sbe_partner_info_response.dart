// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sbe_credentials_response.dart';
import 'sbe_deployment_info_response.dart';
import 'sbe_partner_properties_response.dart';

/// The solution builder extension (SBE) partner deployment info for cluster.
class const SbePartnerInfoResponse({
  /// SBE credentials list for AzureStackHCI cluster deployment.
  final pulumi.Input<List<SbeCredentialsResponse>?>? credentialList,

  /// List of SBE partner properties for AzureStackHCI cluster deployment.
  final pulumi.Input<List<SbePartnerPropertiesResponse>?>? partnerProperties,

  /// SBE package and manifest information for the solution Builder Extension staged for AzureStackHCI cluster deployment.
  final pulumi.Input<SbeDeploymentInfoResponse?>? sbeDeploymentInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialList':
          ?pulumi.Input.mapOptionalInputValue<
            List<SbeCredentialsResponse>,
            List<Map<String, dynamic>>
          >(
            credentialList,
            (value) =>
                pulumi.Input.encodeList<
                  SbeCredentialsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'partnerProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<SbePartnerPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            partnerProperties,
            (value) =>
                pulumi.Input.encodeList<
                  SbePartnerPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sbeDeploymentInfo':
          ?pulumi.Input.mapOptionalInputValue<
            SbeDeploymentInfoResponse,
            Map<String, dynamic>
          >(sbeDeploymentInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialList: pulumi.decodeOptionalInput(
        map['credentialList'],
        (value) =>
            pulumi.decodeObjectList(value, SbeCredentialsResponse.fromMap),
      ),
      partnerProperties: pulumi.decodeOptionalInput(
        map['partnerProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          SbePartnerPropertiesResponse.fromMap,
        ),
      ),
      sbeDeploymentInfo: pulumi.decodeOptionalObjectInput(
        map['sbeDeploymentInfo'],
        SbeDeploymentInfoResponse.fromMap,
      ),
    );
  }
}
