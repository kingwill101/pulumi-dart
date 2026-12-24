// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_task_spec_container_spec_privileges_credential_spec.dart';
import 'service_task_spec_container_spec_privileges_se_linux_context.dart';

class const ServiceTaskSpecContainerSpecPrivileges({
  /// CredentialSpec for managed service account (Windows only)
  final pulumi.Input<ServiceTaskSpecContainerSpecPrivilegesCredentialSpec?>?
  credentialSpec,

  /// SELinux labels of the container
  final pulumi.Input<ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext?>?
  seLinuxContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecPrivilegesCredentialSpec,
            Map<String, dynamic>
          >(credentialSpec, (value) => value.toMap()),
      'seLinuxContext':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext,
            Map<String, dynamic>
          >(seLinuxContext, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialSpec: pulumi.decodeOptionalObjectInput(
        map['credentialSpec'],
        ServiceTaskSpecContainerSpecPrivilegesCredentialSpec.fromMap,
      ),
      seLinuxContext: pulumi.decodeOptionalObjectInput(
        map['seLinuxContext'],
        ServiceTaskSpecContainerSpecPrivilegesSeLinuxContext.fromMap,
      ),
    );
  }
}
