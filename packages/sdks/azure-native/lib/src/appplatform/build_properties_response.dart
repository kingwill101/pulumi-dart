// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apm_reference_response.dart';
import 'build_resource_requests_response.dart';
import 'certificate_reference_response.dart';
import 'triggered_build_result_response.dart';

/// Build resource properties payload
class const BuildPropertiesResponse({
  /// The resource id of agent pool
  final pulumi.Input<String?>? agentPool,

  /// The APMs for this build
  final pulumi.Input<List<ApmReferenceResponse>?>? apms,

  /// The resource id of builder to build the source code
  final pulumi.Input<String?>? builder,

  /// The CA Certificates for this build
  final pulumi.Input<List<CertificateReferenceResponse>?>? certificates,

  /// The environment variables for this build
  final pulumi.Input<Map<String, String>?>? env,

  /// Provisioning state of the KPack build result
  required final pulumi.Input<String> provisioningState,

  /// The relative path of source code
  final pulumi.Input<String?>? relativePath,

  /// The customized build resource for this build
  final pulumi.Input<BuildResourceRequestsResponse?>? resourceRequests,

  /// The build result triggered by this build
  required final pulumi.Input<TriggeredBuildResultResponse>
  triggeredBuildResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPool': ?agentPool,
      'apms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApmReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            apms,
            (value) =>
                pulumi.Input.encodeList<
                  ApmReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'builder': ?builder,
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateReferenceResponse>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateReferenceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'env': ?env,
      'provisioningState': provisioningState,
      'relativePath': ?relativePath,
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            BuildResourceRequestsResponse,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
      'triggeredBuildResult':
          pulumi.Input.mapInputValue<
            TriggeredBuildResultResponse,
            Map<String, dynamic>
          >(triggeredBuildResult, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentPool: pulumi.decodeOptionalInput(
        map['agentPool'],
        pulumi.decodeString,
      ),
      apms: pulumi.decodeOptionalInput(
        map['apms'],
        (value) => pulumi.decodeObjectList(value, ApmReferenceResponse.fromMap),
      ),
      builder: pulumi.decodeOptionalInput(map['builder'], pulumi.decodeString),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(
          value,
          CertificateReferenceResponse.fromMap,
        ),
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        BuildResourceRequestsResponse.fromMap,
      ),
      triggeredBuildResult: pulumi.decodeObjectInput(
        map['triggeredBuildResult'],
        TriggeredBuildResultResponse.fromMap,
      ),
    );
  }
}
