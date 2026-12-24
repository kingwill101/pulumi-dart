// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NotebookInstanceInstanceMetadataServiceConfiguration({
  /// Indicates the minimum IMDS version that the notebook instance supports. When passed "1" is passed. This means that both IMDSv1 and IMDSv2 are supported. Valid values are `1` and `2`.
  final pulumi.Input<String?>? minimumInstanceMetadataServiceVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minimumInstanceMetadataServiceVersion':
          ?minimumInstanceMetadataServiceVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minimumInstanceMetadataServiceVersion: pulumi.decodeOptionalInput(
        map['minimumInstanceMetadataServiceVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
