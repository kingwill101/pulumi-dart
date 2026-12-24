// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Available Solution template Version along with latest revision
class const AvailableSolutionTemplateVersionResponse({
  /// Has this solution template version been configured
  required final pulumi.Input<bool> isConfigured,

  /// Latest Configuration Revision
  required final pulumi.Input<String> latestConfigRevision,

  /// Solution template Version
  required final pulumi.Input<String> solutionTemplateVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isConfigured': isConfigured,
      'latestConfigRevision': latestConfigRevision,
      'solutionTemplateVersion': solutionTemplateVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isConfigured: pulumi.decodeInput(map['isConfigured'], pulumi.decodeBool),
      latestConfigRevision: pulumi.decodeInput(
        map['latestConfigRevision'],
        pulumi.decodeString,
      ),
      solutionTemplateVersion: pulumi.decodeInput(
        map['solutionTemplateVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
