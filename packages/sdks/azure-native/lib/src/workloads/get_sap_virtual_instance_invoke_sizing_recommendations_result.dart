// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSapVirtualInstanceInvokeSizingRecommendations.
class const GetSapVirtualInstanceInvokeSizingRecommendationsResult({
  /// The deployment type. Eg: SingleServer/ThreeTier
  final String? deploymentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'deploymentType': ?deploymentType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentType: pulumi.decodeOptional(
        map['deploymentType'],
        pulumi.decodeString,
      ),
    );
  }
}
