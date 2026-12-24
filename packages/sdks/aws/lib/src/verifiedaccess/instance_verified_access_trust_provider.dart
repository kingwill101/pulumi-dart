// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceVerifiedAccessTrustProvider({
  /// Description for the AWS Verified Access Instance.
  final pulumi.Input<String?>? description,

  /// Type of device-based trust provider.
  final pulumi.Input<String?>? deviceTrustProviderType,

  /// Type of trust provider (user- or device-based).
  final pulumi.Input<String?>? trustProviderType,

  /// Type of user-based trust provider.
  final pulumi.Input<String?>? userTrustProviderType,

  /// ID of the trust provider.
  final pulumi.Input<String?>? verifiedAccessTrustProviderId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'deviceTrustProviderType': ?deviceTrustProviderType,
      'trustProviderType': ?trustProviderType,
      'userTrustProviderType': ?userTrustProviderType,
      'verifiedAccessTrustProviderId': ?verifiedAccessTrustProviderId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceTrustProviderType: pulumi.decodeOptionalInput(
        map['deviceTrustProviderType'],
        pulumi.decodeString,
      ),
      trustProviderType: pulumi.decodeOptionalInput(
        map['trustProviderType'],
        pulumi.decodeString,
      ),
      userTrustProviderType: pulumi.decodeOptionalInput(
        map['userTrustProviderType'],
        pulumi.decodeString,
      ),
      verifiedAccessTrustProviderId: pulumi.decodeOptionalInput(
        map['verifiedAccessTrustProviderId'],
        pulumi.decodeString,
      ),
    );
  }
}
