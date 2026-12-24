// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PreventionDiscoveryConfigTargetOtherCloudTargetFilterCollectionIncludeRegexesPatternAmazonS3BucketRegexAwsAccountRegex({
  /// Regex to test the AWS account ID against. If empty, all accounts match. Example: arn:aws:organizations::123:account/o-b2c3d4/345
  final pulumi.Input<String?>? accountIdRegex,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountIdRegex': ?accountIdRegex};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountIdRegex: pulumi.decodeOptionalInput(
        map['accountIdRegex'],
        pulumi.decodeString,
      ),
    );
  }
}
