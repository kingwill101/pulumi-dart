// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The kubernetes data collection connection configuration
class const DefenderForContainersAwsOfferingKubernetesDataCollectionResponse({
  /// The cloud role ARN in AWS for this feature used for reading data
  final pulumi.Input<String?>? cloudRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cloudRoleArn': ?cloudRoleArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudRoleArn: pulumi.decodeOptionalInput(
        map['cloudRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
