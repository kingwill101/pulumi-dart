// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This information is immutable after the request is created. Only the Request and Usages fields can be set on creation, other fields are derived by Kubernetes and cannot be modified by users.
class const CertificateSigningRequestSpecPatchCertificatesK8sIoV1beta1({
  /// Extra information about the requesting user. See user.Info interface for details.
  final pulumi.Input<Map<String, List<String>>?>? extra,

  /// Group information about the requesting user. See user.Info interface for details.
  final pulumi.Input<List<String>?>? groups,

  /// Base64-encoded PKCS#10 CSR data
  final pulumi.Input<String?>? request,

  /// Requested signer for the request. It is a qualified name in the form: `scope-hostname.io/name`. If empty, it will be defaulted:
  /// 1. If it's a kubelet client certificate, it is assigned
  /// "kubernetes.io/kube-apiserver-client-kubelet".
  /// 2. If it's a kubelet serving certificate, it is assigned
  /// "kubernetes.io/kubelet-serving".
  /// 3. Otherwise, it is assigned "kubernetes.io/legacy-unknown".
  /// Distribution of trust for signers happens out of band. You can select on this field using `spec.signerName`.
  final pulumi.Input<String?>? signerName,

  /// UID information about the requesting user. See user.Info interface for details.
  final pulumi.Input<String?>? uid,

  /// allowedUsages specifies a set of usage contexts the key will be valid for. See: https://tools.ietf.org/html/rfc5280#section-4.2.1.3
  /// https://tools.ietf.org/html/rfc5280#section-4.2.1.12
  final pulumi.Input<List<String>?>? usages,

  /// Information about the requesting user. See user.Info interface for details.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extra': ?extra,
      'groups': ?groups,
      'request': ?request,
      'signerName': ?signerName,
      'uid': ?uid,
      'usages': ?usages,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extra: pulumi.decodeOptionalInput(
        map['extra'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      request: pulumi.decodeOptionalInput(map['request'], pulumi.decodeString),
      signerName: pulumi.decodeOptionalInput(
        map['signerName'],
        pulumi.decodeString,
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      usages: pulumi.decodeOptionalInput(
        map['usages'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
