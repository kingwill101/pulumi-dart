// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ssis environment reference.
class const SsisEnvironmentReferenceResponse({
  /// Environment folder name.
  final pulumi.Input<String?>? environmentFolderName,

  /// Environment name.
  final pulumi.Input<String?>? environmentName,

  /// Environment reference id.
  final pulumi.Input<double?>? id,

  /// Reference type
  final pulumi.Input<String?>? referenceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentFolderName': ?environmentFolderName,
      'environmentName': ?environmentName,
      'id': ?id,
      'referenceType': ?referenceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentFolderName: pulumi.decodeOptionalInput(
        map['environmentFolderName'],
        pulumi.decodeString,
      ),
      environmentName: pulumi.decodeOptionalInput(
        map['environmentName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      referenceType: pulumi.decodeOptionalInput(
        map['referenceType'],
        pulumi.decodeString,
      ),
    );
  }
}
