// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The AWS connector environment data
class const AwsEnvironmentDataResponse({
  /// The AWS account name
  required final pulumi.Input<String> accountName,

  /// The type of the environment data.
  /// Expected value is 'AwsAccount'.
  required final pulumi.Input<String> environmentType,

  /// The AWS account's organizational data
  final pulumi.Input<dynamic>? organizationalData,

  /// list of regions to scan
  final pulumi.Input<List<String>?>? regions,

  /// Scan interval in hours (value should be between 1-hour to 24-hours)
  final pulumi.Input<double?>? scanInterval,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'environmentType': environmentType,
      'organizationalData': ?organizationalData,
      'regions': ?regions,
      'scanInterval': ?scanInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      environmentType: pulumi.decodeInput(
        map['environmentType'],
        pulumi.decodeString,
      ),
      organizationalData: pulumi.decodeOptionalInput(
        map['organizationalData'],
        (value) => value,
      ),
      regions: pulumi.decodeOptionalInput(
        map['regions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scanInterval: pulumi.decodeOptionalInput(
        map['scanInterval'],
        pulumi.decodeNumber,
      ),
    );
  }
}
