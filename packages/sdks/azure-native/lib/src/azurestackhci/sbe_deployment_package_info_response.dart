// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Solution builder extension (SBE) deployment package information.
class const SbeDeploymentPackageInfoResponse({
  /// SBE deployment validation code.
  required final pulumi.Input<String> code,

  /// A detailed message that explains the SBE package validation result.
  required final pulumi.Input<String> message,

  /// This represents discovered update results for matching updates and store it as SBE manifest.
  required final pulumi.Input<String> sbeManifest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code': code,
      'message': message,
      'sbeManifest': sbeManifest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      sbeManifest: pulumi.decodeInput(map['sbeManifest'], pulumi.decodeString),
    );
  }
}
