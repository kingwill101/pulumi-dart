// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataTransferConfigSensitiveParams({
  /// The Secret Access Key of the AWS account transferring data from.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  final pulumi.Input<String?>? secretAccessKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// (Optional, Write-Only)
  /// The Secret Access Key of the AWS account transferring data from.
  /// **Note**: This property is write-only and will not be read from the API.
  ///
  /// &gt; **Note:** One of `secretAccessKey` or `secretAccessKeyWo` can only be set.
  final pulumi.Input<String?>? secretAccessKeyWo,

  /// Triggers update of `secretAccessKeyWo` write-only. Increment this value when an update to `secretAccessKeyWo` is needed. For more info see [updating write-only arguments](https://www.terraform.io/docs/providers/google/guides/using_write_only_arguments.html#updating-write-only-arguments)
  final pulumi.Input<String?>? secretAccessKeyWoVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretAccessKey': ?secretAccessKey,
      'secretAccessKeyWo': ?secretAccessKeyWo,
      'secretAccessKeyWoVersion': ?secretAccessKeyWoVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
      secretAccessKeyWo: pulumi.decodeOptionalInput(
        map['secretAccessKeyWo'],
        pulumi.decodeString,
      ),
      secretAccessKeyWoVersion: pulumi.decodeOptionalInput(
        map['secretAccessKeyWoVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
