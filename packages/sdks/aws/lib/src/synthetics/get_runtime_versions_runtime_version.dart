// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRuntimeVersionsRuntimeVersion({
  /// Date of deprecation if the runtme version is deprecated.
  required final pulumi.Input<String> deprecationDate,

  /// Description of the runtime version, created by Amazon.
  required final pulumi.Input<String> description,

  /// Date that the runtime version was released.
  required final pulumi.Input<String> releaseDate,

  /// Name of the runtime version.
  /// For a list of valid runtime versions, see [Canary Runtime Versions](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html).
  required final pulumi.Input<String> versionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deprecationDate': deprecationDate,
      'description': description,
      'releaseDate': releaseDate,
      'versionName': versionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deprecationDate: pulumi.decodeInput(
        map['deprecationDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      releaseDate: pulumi.decodeInput(map['releaseDate'], pulumi.decodeString),
      versionName: pulumi.decodeInput(map['versionName'], pulumi.decodeString),
    );
  }
}
