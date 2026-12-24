// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_provisioning_recommendation_output_response.dart';

/// Result data returned by getFileShareProvisioningRecommendation.
class const GetFileShareProvisioningRecommendationResult({
  /// The properties of the file share provisioning recommendation output.
  final FileShareProvisioningRecommendationOutputResponse? properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'properties': ?properties?.toMap()};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeNullableObject(
        map['properties'],
        FileShareProvisioningRecommendationOutputResponse.fromMap,
      ),
    );
  }
}
