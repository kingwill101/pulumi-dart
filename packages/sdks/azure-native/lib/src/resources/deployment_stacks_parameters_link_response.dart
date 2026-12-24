// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Entity representing the reference to the deployment parameters.
class const DeploymentStacksParametersLinkResponse({
  /// If included, must match the ContentVersion in the template.
  final pulumi.Input<String?>? contentVersion,

  /// The URI of the parameters file.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contentVersion': ?contentVersion, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentVersion: pulumi.decodeOptionalInput(
        map['contentVersion'],
        pulumi.decodeString,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
