// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_type.dart';
import 'member_identity_certificate.dart';

/// Additional Managed CCF properties.
class const ManagedCCFProperties({
  /// Deployment Type of Managed CCF
  final pulumi.Input<DeploymentType?>? deploymentType,

  /// List of member identity certificates for  Managed CCF
  final pulumi.Input<List<MemberIdentityCertificate>?>?
  memberIdentityCertificates,

  /// Number of CCF nodes in the Managed CCF.
  final pulumi.Input<int?>? nodeCount,

  /// Object representing RunningState for Managed CCF.
  final pulumi.Input<dynamic>? runningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentType':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentType,
            Map<String, dynamic>
          >(deploymentType, (value) => value.toMap()),
      'memberIdentityCertificates':
          ?pulumi.Input.mapOptionalInputValue<
            List<MemberIdentityCertificate>,
            List<Map<String, dynamic>>
          >(
            memberIdentityCertificates,
            (value) =>
                pulumi.Input.encodeList<
                  MemberIdentityCertificate,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodeCount': ?nodeCount,
      'runningState': ?runningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentType: pulumi.decodeOptionalObjectInput(
        map['deploymentType'],
        DeploymentType.fromMap,
      ),
      memberIdentityCertificates: pulumi.decodeOptionalInput(
        map['memberIdentityCertificates'],
        (value) =>
            pulumi.decodeObjectList(value, MemberIdentityCertificate.fromMap),
      ),
      nodeCount: pulumi.decodeOptionalInput(map['nodeCount'], pulumi.decodeInt),
      runningState: pulumi.decodeOptionalInput(
        map['runningState'],
        (value) => value,
      ),
    );
  }
}
