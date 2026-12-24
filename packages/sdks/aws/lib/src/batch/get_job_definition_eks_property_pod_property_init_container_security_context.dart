// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetJobDefinitionEksPropertyPodPropertyInitContainerSecurityContext({
  /// Whether or not a container or a Kubernetes pod is allowed to gain more privileges than its parent process. The default value is `false`.
  required final pulumi.Input<bool> allowPrivilegeEscalation,

  /// When this parameter is true, the container is given elevated permissions on the host container instance (similar to the root user).
  required final pulumi.Input<bool> privileged,

  /// When this parameter is `true`, the container is given read-only access to its root file system. The default value is `false`.
  required final pulumi.Input<bool> readOnlyRootFileSystem,

  /// When this parameter is specified, the container is run as the specified group ID (gid). If this parameter isn't specified, the default is the group that's specified in the image metadata.
  required final pulumi.Input<int> runAsGroup,

  /// When this parameter is specified, the container is run as a user with a uid other than 0. If this parameter isn't specified, so such rule is enforced.
  required final pulumi.Input<bool> runAsNonRoot,

  /// When this parameter is specified, the container is run as the specified user ID (uid). If this parameter isn't specified, the default is the user that's specified in the image metadata.
  required final pulumi.Input<int> runAsUser,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPrivilegeEscalation': allowPrivilegeEscalation,
      'privileged': privileged,
      'readOnlyRootFileSystem': readOnlyRootFileSystem,
      'runAsGroup': runAsGroup,
      'runAsNonRoot': runAsNonRoot,
      'runAsUser': runAsUser,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPrivilegeEscalation: pulumi.decodeInput(
        map['allowPrivilegeEscalation'],
        pulumi.decodeBool,
      ),
      privileged: pulumi.decodeInput(map['privileged'], pulumi.decodeBool),
      readOnlyRootFileSystem: pulumi.decodeInput(
        map['readOnlyRootFileSystem'],
        pulumi.decodeBool,
      ),
      runAsGroup: pulumi.decodeInput(map['runAsGroup'], pulumi.decodeInt),
      runAsNonRoot: pulumi.decodeInput(map['runAsNonRoot'], pulumi.decodeBool),
      runAsUser: pulumi.decodeInput(map['runAsUser'], pulumi.decodeInt),
    );
  }
}
