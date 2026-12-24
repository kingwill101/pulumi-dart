// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'apm_reference.dart';
import 'build_resource_requests.dart';
import 'certificate_reference.dart';

/// Build resource properties payload
class const BuildProperties({
  /// The resource id of agent pool
  final pulumi.Input<String?>? agentPool,

  /// The APMs for this build
  final pulumi.Input<List<ApmReference>?>? apms,

  /// The resource id of builder to build the source code
  final pulumi.Input<String?>? builder,

  /// The CA Certificates for this build
  final pulumi.Input<List<CertificateReference>?>? certificates,

  /// The environment variables for this build
  final pulumi.Input<Map<String, String>?>? env,

  /// The relative path of source code
  final pulumi.Input<String?>? relativePath,

  /// The customized build resource for this build
  final pulumi.Input<BuildResourceRequests?>? resourceRequests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentPool': ?agentPool,
      'apms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApmReference>,
            List<Map<String, dynamic>>
          >(
            apms,
            (value) =>
                pulumi.Input.encodeList<ApmReference, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'builder': ?builder,
      'certificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<CertificateReference>,
            List<Map<String, dynamic>>
          >(
            certificates,
            (value) =>
                pulumi.Input.encodeList<
                  CertificateReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'env': ?env,
      'relativePath': ?relativePath,
      'resourceRequests':
          ?pulumi.Input.mapOptionalInputValue<
            BuildResourceRequests,
            Map<String, dynamic>
          >(resourceRequests, (value) => value.toMap()),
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
        (value) => pulumi.decodeObjectList(value, ApmReference.fromMap),
      ),
      builder: pulumi.decodeOptionalInput(map['builder'], pulumi.decodeString),
      certificates: pulumi.decodeOptionalInput(
        map['certificates'],
        (value) => pulumi.decodeObjectList(value, CertificateReference.fromMap),
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      relativePath: pulumi.decodeOptionalInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      resourceRequests: pulumi.decodeOptionalObjectInput(
        map['resourceRequests'],
        BuildResourceRequests.fromMap,
      ),
    );
  }
}
