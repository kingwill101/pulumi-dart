// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_context_capabilities_definition_response.dart';

/// The security context for the container.
class const SecurityContextDefinitionResponse({
  /// A boolean value indicating whether the init process can elevate its privileges
  final pulumi.Input<bool?>? allowPrivilegeEscalation,

  /// The capabilities to add or drop from a container.
  final pulumi.Input<SecurityContextCapabilitiesDefinitionResponse?>?
  capabilities,

  /// The flag to determine if the container permissions is elevated to Privileged.
  final pulumi.Input<bool?>? privileged,

  /// Sets the User GID for the container.
  final pulumi.Input<int?>? runAsGroup,

  /// Sets the User UID for the container.
  final pulumi.Input<int?>? runAsUser,

  /// a base64 encoded string containing the contents of the JSON in the seccomp profile
  final pulumi.Input<String?>? seccompProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowPrivilegeEscalation': ?allowPrivilegeEscalation,
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityContextCapabilitiesDefinitionResponse,
            Map<String, dynamic>
          >(capabilities, (value) => value.toMap()),
      'privileged': ?privileged,
      'runAsGroup': ?runAsGroup,
      'runAsUser': ?runAsUser,
      'seccompProfile': ?seccompProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowPrivilegeEscalation: pulumi.decodeOptionalInput(
        map['allowPrivilegeEscalation'],
        pulumi.decodeBool,
      ),
      capabilities: pulumi.decodeOptionalObjectInput(
        map['capabilities'],
        SecurityContextCapabilitiesDefinitionResponse.fromMap,
      ),
      privileged: pulumi.decodeOptionalInput(
        map['privileged'],
        pulumi.decodeBool,
      ),
      runAsGroup: pulumi.decodeOptionalInput(
        map['runAsGroup'],
        pulumi.decodeInt,
      ),
      runAsUser: pulumi.decodeOptionalInput(map['runAsUser'], pulumi.decodeInt),
      seccompProfile: pulumi.decodeOptionalInput(
        map['seccompProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
