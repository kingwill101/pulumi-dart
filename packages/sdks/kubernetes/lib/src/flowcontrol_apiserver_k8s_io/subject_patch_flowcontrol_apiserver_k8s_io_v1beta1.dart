// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_subject_patch_flowcontrol_apiserver_k8s_io_v1beta1.dart';
import 'service_account_subject_patch_flowcontrol_apiserver_k8s_io_v1beta1.dart';
import 'user_subject_patch_flowcontrol_apiserver_k8s_io_v1beta1.dart';

/// Subject matches the originator of a request, as identified by the request authentication system. There are three ways of matching an originator; by user, group, or service account.
class const SubjectPatchFlowcontrolApiserverK8sIoV1beta1({
  final pulumi.Input<GroupSubjectPatchFlowcontrolApiserverK8sIoV1beta1?>? group,

  /// Required
  final pulumi.Input<String?>? kind,
  final pulumi.Input<
    ServiceAccountSubjectPatchFlowcontrolApiserverK8sIoV1beta1?
  >?
  serviceAccount,
  final pulumi.Input<UserSubjectPatchFlowcontrolApiserverK8sIoV1beta1?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group':
          ?pulumi.Input.mapOptionalInputValue<
            GroupSubjectPatchFlowcontrolApiserverK8sIoV1beta1,
            Map<String, dynamic>
          >(group, (value) => value.toMap()),
      'kind': ?kind,
      'serviceAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceAccountSubjectPatchFlowcontrolApiserverK8sIoV1beta1,
            Map<String, dynamic>
          >(serviceAccount, (value) => value.toMap()),
      'user':
          ?pulumi.Input.mapOptionalInputValue<
            UserSubjectPatchFlowcontrolApiserverK8sIoV1beta1,
            Map<String, dynamic>
          >(user, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalObjectInput(
        map['group'],
        GroupSubjectPatchFlowcontrolApiserverK8sIoV1beta1.fromMap,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      serviceAccount: pulumi.decodeOptionalObjectInput(
        map['serviceAccount'],
        ServiceAccountSubjectPatchFlowcontrolApiserverK8sIoV1beta1.fromMap,
      ),
      user: pulumi.decodeOptionalObjectInput(
        map['user'],
        UserSubjectPatchFlowcontrolApiserverK8sIoV1beta1.fromMap,
      ),
    );
  }
}
