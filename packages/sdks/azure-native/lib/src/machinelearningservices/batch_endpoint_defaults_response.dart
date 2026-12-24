// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Batch endpoint default values
class const BatchEndpointDefaultsResponse({
  /// Name of the deployment that will be default for the endpoint.
  /// This deployment will end up getting 100% traffic when the endpoint scoring URL is invoked.
  final pulumi.Input<String?>? deploymentName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentName': ?deploymentName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
    );
  }
}
